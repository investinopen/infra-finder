# frozen_string_literal: true

# The primary content model for this application.
class Solution < ApplicationRecord
  include ActiveSnapshot
  include Commentable
  include SolutionInterface
  include SluggedByName
  include TimestampScopes

  DRAFTS_LIMIT = 2

  resourcify

  pg_enum! :claim_state, as: :solution_claim_state, allow_blank: false, default: "unclaimed"

  pg_enum! :publication, as: :publication, allow_blank: false, default: :unpublished

  attribute :flags, Solutions::Flags.to_type

  belongs_to :provider, inverse_of: :solutions, counter_cache: true, touch: true

  has_many :provider_editor_assignments, through: :provider

  has_many :collection_items, inverse_of: :solution, dependent: :destroy
  has_many :comparison_items, inverse_of: :solution, dependent: :destroy
  has_many :comparison_share_items, inverse_of: :solution, dependent: :destroy
  has_many :solution_drafts, -> { in_recent_order }, inverse_of: :solution, dependent: :destroy
  has_many :solution_editor_assignments, inverse_of: :solution, dependent: :destroy
  has_one :solution_intake, inverse_of: :solution, dependent: :nullify
  has_many_readonly :solution_revisions, -> { in_recent_order }, inverse_of: :solution

  has_one_readonly :derived_claim, class_name: "SolutionDerivedClaim", inverse_of: :solution

  expose_ransackable_associations! :provider, :solution_drafts
  expose_ransackable_attributes! :provider_id, :publication
  expose_ransackable_scopes! :with_pending_drafts, :with_reviewable_drafts, :published, :unpublished

  delegate :name, to: :provider, prefix: true
  delegate :assign_editor!, to: :provider
  delegate :claim_state, to: :derived_claim, allow_nil: true, prefix: :derived

  scope :in_default_order, -> { in_alphabetical_order }

  scope :sans_initial_revision, -> { where.not(id: SolutionRevision.initial_revision.select(:solution_id)) }
  scope :with_initial_revision, -> { where(id: SolutionRevision.initial_revision.select(:solution_id)) }

  scope :with_solution_categories, ->(categories) { where(id: SolutionCategoryLink.where(solution_category: categories).select(:solution_id)) }

  scope :with_editor_access_for, ->(user) { joins(:provider).merge(Provider.with_editor_access_for(user)) }
  scope :with_pending_drafts, -> { where(id: SolutionDraft.in_state(:pending).select(:solution_id)) }
  scope :with_reviewable_drafts, -> { where(id: SolutionDraft.in_state(:in_review).select(:solution_id)) }

  scope :flagged_with, ->(key, value = true) { where(arel_json_contains(:flags, key => value)) }

  Solutions::Flags.scopes.each do |flag, scope_name|
    flag_name = :"#{flag}_flag"

    ransacker flag_name, formatter: ->(v) { arel_named_fn("to_jsonb", v) }, type: :boolean do
      arel_json_get(:flags, flag)
    end

    expose_ransackable_attributes! flag_name

    scope scope_name, -> { flagged_with(flag, true) }

    expose_ransackable_scopes! scope_name
  end

  before_validation :derive_flags!
  before_validation :derive_empty_properties_count!
  before_validation :check_claiming!
  before_validation :maybe_touch_published_at!, if: :publication_changed?

  after_save :purge_comparisons!, if: :unpublished?

  after_save_commit :asynchronously_update_open_drafts!, if: :mutable_drafts?

  # @!attribute [r] drafts_limit
  # @return [Integer]
  def drafts_limit = DRAFTS_LIMIT

  def drafts_limit_met? = solution_drafts.pending.count >= drafts_limit

  # Whether this save makes the solution published.
  #
  # @return [Boolean]
  def publishing? = publication_changed? && published?

  # Publishing makes a solution visible to others, so any save that publishes it
  # must also pass the `:complete` validations, whatever context it was given.
  # Saving a solution that is already published does not require completeness.
  #
  # @param [Symbol, <Symbol>, nil] context
  # @return [Boolean]
  def valid?(context = nil)
    context ||= default_validation_context

    context = [*context, :complete] if publishing?

    super
  end

  def claimable? = ClaimFormConfig.available? && unclaimed?

  # @return [String, nil]
  def claim_form_url
    return unless claimable?

    ClaimFormConfig.url_for(self)
  end

  # @see Solutions::CreateDraft
  monadic_matcher! def create_draft(...)
    call_operation("solutions.create_draft", self, ...)
  end

  # @!group Flags

  # @see Solutions::CalculateFlags
  # @see Solutions::FlagsCalculator
  # @return [Dry::Monads::Success(Solutions::Flags)]
  monadic_operation! def calculate_flags
    call_operation("solutions.calculate_flags", self)
  end

  # @see Solutions::CheckFlags
  # @return [Dry::Monads::Success(Boolean)]
  monadic_operation! def check_flags
    call_operation("solutions.check_flags", self)
  end

  # @api private
  # @return [void]
  def derive_flags!
    self.flags = calculate_flags!
  end

  # @!endgroup Flags

  # @!group Empty Properties

  # @see Solutions::CountEmptyProperties
  # @see Solutions::EmptyPropertiesCounter
  # @return [Dry::Monads::Success(Integer)]
  monadic_operation! def count_empty_properties
    call_operation("solutions.count_empty_properties", self)
  end

  # @see Solutions::CheckEmptyPropertiesCount
  # @return [Dry::Monads::Success(Boolean)]
  monadic_operation! def check_empty_properties_count
    call_operation("solutions.check_empty_properties_count", self)
  end

  # @api private
  # @return [void]
  def derive_empty_properties_count!
    self.empty_properties_count = count_empty_properties!
  end

  # @!endgroup Empty Properties

  # @!group Drafts

  # `all_drafts_count` is a counter cache; this one depends on draft state, so it is recomputed.
  #
  # @see SolutionDraft#refresh_solution_draft_counts!
  # @return [void]
  def refresh_pending_and_in_review_drafts_count!
    update_columns(pending_and_in_review_drafts_count: solution_drafts.mutable.count)
  end

  # @api private
  # @note Called during draft creation.
  # @return [void]
  def maintain_draft_number!
    inherit_max_draft_number!

    update_columns(draft_number:) if draft_number_changed?
  end

  # @return [Boolean]
  def mutable_drafts? = pending_and_in_review_drafts_count.to_i.positive?

  # @return [Integer]
  def next_draft_number = draft_number + 1

  # @api private
  # @see SolutionDrafts::UpdateFromSolutionJob
  # @return [void]
  def asynchronously_update_open_drafts!
    solution_drafts.mutable.each do |draft|
      SolutionDrafts::UpdateFromSolutionJob.perform_later draft
    end
  end

  # @!endgroup Drafts

  # @!group Revisions

  monadic_operation! def create_revision(**options)
    call_operation("solutions.revisions.create", self, **options)
  end

  monadic_operation! def extract_revision_data
    call_operation("solutions.revisions.extract_data", self)
  end

  monadic_operation! def initialize_revision(**options)
    call_operation("solutions.revisions.initialize", self, **options)
  end

  # @!endgroup Revisions

  private

  # @return [void]
  def check_claiming!
    self.claim_state = derived_claim_state || "unclaimed"
  end

  # @return [Integer]
  def check_max_draft_number
    [draft_number, solution_drafts.maximum(:draft_number)].compact.max
  end

  # @return [void]
  def inherit_max_draft_number!
    self.draft_number = check_max_draft_number
  end

  # @return [void]
  def maybe_touch_published_at!
    self.published_at = published? ? Time.current : nil
  end

  # @return [void]
  def purge_comparisons!
    comparison_items.destroy_all
    comparison_share_items.destroy_all
  end

  class << self
    # @return [<String>]
    def active_country_codes
      unscoped.distinct.where.not(country_code: nil).pluck(:country_code)
    end

    # @param [String] name
    # @return [String, nil]
    def identifier_by_name(name)
      where(name:).pick(:identifier)
    end

    # @param [User, nil] _user
    # @return [ActiveRecord::Relation<Solution>]
    def publicly_accessible_for(_user)
      published
    end

    # Solutions that are incomplete or otherwise invalid are left unpublished.
    #
    # @yieldparam [Solution] solution one that could not be published, with its errors
    # @return [Integer] count actually changed to published
    def publish_all!
      count = 0

      unpublished.find_each do |solution|
        if solution.update(publication: :published)
          count += 1
        elsif block_given?
          yield solution
        end
      end

      return count
    end

    # @param [<String>] ids
    # @return [Integer] count actually changed to unpublished
    def unpublish_all!
      count = 0

      published.find_each do |solution|
        solution.unpublished!

        count += 1
      end

      return count
    end
  end
end
