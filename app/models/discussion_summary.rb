# frozen_string_literal: true

# An aggregated summary of {Discussion} and {Comment} activity for a {Commentable}.
class DiscussionSummary < ApplicationRecord
  include CommentableAdjacent
  include HasEphemeralSystemSlug
  include ObjectInspector::InspectBehaviors
  include TimestampScopes

  pg_enum! :state, as: :discussion_summary_state, default: "inactive", allow_blank: false
  pg_enum! :target, as: :discussion_target, default: "other", prefix: :on, allow_blank: false

  belongs_to :commentable, polymorphic: true, inverse_of: :discussion_summary

  scope :in_default_order, -> { order(state: :asc, last_commented_at: :asc, updated_at: :desc) }

  define_simple_lookups! :state, :target

  validates :commentable_id, uniqueness: { scope: :commentable_type }

  private

  # @return [void]
  def derive_target!
    case commentable
    in Solution
      self.target = :solution
    in SolutionDraft
      self.target = :solution_draft
    in SolutionIntake
      self.target = :solution_intake
    else
      self.target = :other
    end
  end

  def inspect_identification = identify(:commentable)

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
