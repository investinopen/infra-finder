# frozen_string_literal: true

module DiscussionScoped
  extend ActiveSupport::Concern

  include CommentableAdjacent

  included do
    pg_enum! :scope, as: :discussion_scope, default: "general", prefix: :for
    pg_enum! :target, as: :discussion_target, default: "other", prefix: :on

    belongs_to_readonly :solution, optional: true
    belongs_to_readonly :solution_draft, optional: true
    belongs_to_readonly :solution_intake, optional: true

    scope :in_scoped_order, -> { lazily_order(:discussion_scoped) }

    define_simple_lookups! :scope, :target, :property_reference

    before_validation :derive_details!
  end

  # @return [void]
  def derive_details!
    case commentable
    in Solution
      self.scope = derive_scope
      self.target = :solution
      self.solution = commentable
      self.solution_draft = self.solution_intake = nil
    in SolutionDraft
      self.scope = derive_scope
      self.target = :solution_draft
      self.solution = commentable.solution
      self.solution_draft = commentable
      self.solution_intake = nil
    in SolutionIntake
      self.scope = derive_scope
      self.target = :solution_intake
      self.solution_intake = commentable
      self.solution = commentable.solution
      self.solution_draft = nil
    else
      self.scope = :general
      self.target = :other
      self.solution = self.solution_draft = self.solution_intake = self.property_reference = nil
    end
  end

  private

  def derive_scope
    if property_reference.present?
      :property
    else
      :general
    end
  end

  module ClassMethods
    def discussion_scoped_order_expression(direction: "asc")
      [
        arel_table[:scope].send(direction).nulls_first,
        *PropertyReference.default_order_expression(direction:)
      ].flatten
    end

    def prepare_order_for_discussion_scoped = left_outer_joins(:property_reference)
  end
end
