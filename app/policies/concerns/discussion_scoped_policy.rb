# frozen_string_literal: true

# @see DiscussionScoped
module DiscussionScopedPolicy
  extend ActiveSupport::Concern

  private

  # @see DiscussionScoped.with_editor_access_for
  # @param [ActiveRecord::Relation<DiscussionScoped>] relation
  # @return [ActiveRecord::Relation<DiscussionScoped>]
  def resolve_scope_for_authenticated(relation)
    relation.with_editor_access_for(user)
  end
end
