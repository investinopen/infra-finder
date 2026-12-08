# frozen_string_literal: true

# A comment left by an admin or editor on a {Commentable} record.
class Comment < ApplicationRecord
  include DiscussionScoped
  include TimestampScopes

  pg_enum! :identity, as: :commenter_identity, default: "unknown", prefix: :from

  belongs_to :commentable, polymorphic: true, inverse_of: :comments

  belongs_to :discussion, inverse_of: :comments

  belongs_to :property_reference, inverse_of: :comments, optional: true

  belongs_to :user, inverse_of: :authored_comments, optional: true

  delegate :kind, to: :user, prefix: true, allow_nil: true

  scope :in_default_order, -> { in_scoped_order.in_oldest_order.order(id: :desc) }

  define_simple_lookups! :identity, :user

  validates :body, presence: true

  before_validation :derive_discussion!, on: :create

  before_validation :derive_identity!, on: :create

  after_create :refresh_discussion!

  after_destroy :refresh_discussion!

  # @see Discussions::Fetch
  # @see Discussions::Fetcher
  # @return [Dry::Monads::Success(Discussion)]
  monadic_operation! def fetch_discussion
    call_operation("discussions.fetch", commentable:, property_reference:)
  end

  # @see Discussion#refresh!
  # @return [void]
  def refresh_discussion!
    discussion.refresh!(comment: self)
  end

  private

  # @return [void]
  def derive_discussion!
    self.discussion ||= fetch_discussion!
  end

  # @return [String]
  def derive_identity
    case user_kind
    in "super_admin"
      "super_admin"
    in "admin"
      "admin"
    in "editor"
      "editor"
    else
      "unknown"
    end
  end

  # @return [void]
  def derive_identity!
    self.identity = derive_identity
  end
end
