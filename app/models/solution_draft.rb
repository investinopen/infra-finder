# frozen_string_literal: true

# A draft of a {Solution} created by a {User}, to be reviewed by an administrator.
#
# @see SolutionDrafts::StateMachine
# @see SolutionDraftTransition
class SolutionDraft < ApplicationRecord
  include Commentable
  include SolutionInterface
  include Submittable
  include TimestampScopes
  include UsesStatesman

  pg_enum! :state, as: :solution_draft_state, default: :pending, allow_blank: false

  has_state_machine!

  submittable_as! :draft

  clear_exposed_ransackable_attributes!

  ransackable_minimum_allowance! :editor

  expose_ransackable_associations! :user, on: :editor

  expose_ransackable_attributes! :solution_id, :user_id, on: :editor

  belongs_to :solution, inverse_of: :solution_drafts, optional: true, counter_cache: :all_drafts_count
  belongs_to :user, inverse_of: :solution_drafts, optional: true

  has_one :provider, through: :solution

  has_many :solution_revisions, inverse_of: :solution_draft, dependent: :nullify

  has_one_readonly :submission_status, class_name: "SolutionDraftSubmissionStatus", inverse_of: :solution_draft

  has_one :submission, class_name: "SolutionDraftSubmission", inverse_of: :solution_draft, dependent: :delete

  scope :in_default_order, -> { in_recent_order }

  scope :mutable, -> { in_state(:pending, :in_review) }

  scope :pending, -> { in_state(:pending) }
  scope :in_review, -> { in_state(:in_review) }
  scope :approved, -> { in_state(:approved) }
  scope :rejected, -> { in_state(:rejected) }

  delegate :name, to: :provider, prefix: true, allow_nil: true

  delegate :maintain_draft_number!, :next_draft_number, to: :solution, allow_nil: true

  before_validation :inherit_draft_number!, on: :create

  validates :draft_number, presence: true, uniqueness: { scope: :solution_id }

  after_create :maintain_draft_number!

  after_create :refresh_solution_draft_counts!

  after_destroy :refresh_solution_draft_counts!

  # Runs on every save because association changes don't show up in `saved_changes`.
  after_save :check!, if: :mutable?

  # @!group Stateful Workflow Methods

  monadic_matcher! def approve(**options)
    call_operation("solution_drafts.approve", self, **options)
  end

  monadic_matcher! def reject(**options)
    call_operation("solution_drafts.reject", self, **options)
  end

  monadic_matcher! def request_review(**options)
    call_operation("solution_drafts.request_review", self, **options)
  end

  monadic_matcher! def request_revision(**options)
    call_operation("solution_drafts.request_revision", self, **options)
  end

  # @!endgroup Stateful Workflow Methods

  # @see SolutionDrafts::Check
  monadic_operation! def check
    call_operation("solution_drafts.check", self)
  end

  # @see SolutionDrafts::UpdateFromSolution
  monadic_operation! def update_from_solution
    call_operation("solution_drafts.update_from_solution", self)
  end

  # @see SolutionDrafts::FetchChangedFields
  monadic_operation! def fetch_changed_fields
    call_operation("solution_drafts.fetch_changed_fields", self)
  end

  # @see Solution#refresh_pending_and_in_review_drafts_count!
  # @return [void]
  def refresh_solution_draft_counts!
    solution&.refresh_pending_and_in_review_drafts_count!
  end

  def claimable? = false

  def finalized? = in_state?(:approved, :rejected)

  def mutable? = in_state?(:pending, :in_review)

  def pending_logo_change?
    in_state?(:pending, :in_review) && "logo".in?(draft_overrides)
  end

  # @return [<SolutionDrafts::ChangedField>]
  def changed_fields = fetch_changed_fields.value_or([])

  private

  # @return [void]
  def inherit_draft_number!
    self.draft_number = next_draft_number
  end

  class << self
    # @param [User] user
    # @return [ActiveRecord::Relation<SolutionDraft>]
    def with_editor_access_for(user) = joins(:solution).merge(Solution.with_editor_access_for(user))
  end
end
