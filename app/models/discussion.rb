# frozen_string_literal: true

# A discussion represents a thread of {Comment}s tied to a {Commentable}
# as well as an optional {PropertyReference}.
class Discussion < ApplicationRecord
  include DiscussionScoped
  include ObjectInspector::InspectBehaviors
  include TimestampScopes
  include UsesStatesman

  pg_enum! :state, as: :discussion_state, default: "pending"

  has_state_machine!

  belongs_to :commentable, polymorphic: true, inverse_of: :discussions

  belongs_to :property_reference, inverse_of: :discussions, optional: true

  has_many :comments, inverse_of: :discussion, dependent: :restrict_with_error

  scope :in_default_order, -> { in_scoped_order.in_oldest_order.order(id: :desc) }

  validates :commentable_id, uniqueness: { scope: :commentable_type, if: :for_general? }

  validates :property_reference_id, uniqueness: { scope: %i[commentable_id commentable_type], if: :for_property? }

  after_commit :summarize!

  # @see Discussions::Refresh
  # @see Discussions::Refresher
  # @return [Dry::Monads::Success(Discussion)]
  monadic_operation! def refresh(**)
    call_operation("discussions.refresh", self, **)
  end

  # @see Discussions::Reopen
  # @see Discussions::Reopener
  # @return [Dry::Monads::Success(Discussion)]
  monadic_operation! def reopen(**)
    call_operation("discussions.reopen", self, **)
  end

  # @see Discussions::Resolve
  # @see Discussions::Resolver
  # @return [Dry::Monads::Success(Discussion)]
  monadic_operation! def resolve(**)
    call_operation("discussions.resolve", self, **)
  end

  # @see Discussions::Summarize
  # @see Discussions::Summarizer
  # @return [Dry::Monads::Success(Integer)]
  monadic_operation! def summarize(**)
    call_operation("discussions.summarize", **)
  end

  private

  def inspect_identification = identify(:commentable)

  def inspect_flags(scope:)
    scope.join_flags([target, self.scope])
  end

  class << self
    def last_commented_at_order_expression(direction: "desc")
      arel_table[:last_commented_at].send(direction).nulls_last
    end

    def last_resolved_at_order_expression(direction: "desc")
      arel_table[:last_resolved_at].send(direction).nulls_last
    end

    def last_reopened_at_order_expression(direction: "desc")
      arel_table[:last_reopened_at].send(direction).nulls_last
    end
  end
end
