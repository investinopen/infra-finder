# frozen_string_literal: true

# @see CommentableAdjacent
module CommentableAdjacentPolicy
  extend ActiveSupport::Concern

  def show? = allowed_to?(:show?, record.commentable)

  private

  # @see CommentableAdjacent.with_editor_access_for
  # @param [ActiveRecord::Relation<CommentableAdjacent>] relation
  # @return [ActiveRecord::Relation<CommentableAdjacent>]
  def resolve_scope_for_authenticated(relation)
    relation.with_editor_access_for(user)
  end
end
