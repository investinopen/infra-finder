# frozen_string_literal: true

# A concern for models that `belong_to` a {Commentable},
# and subsequently derive scopes and such related to it.
module CommentableAdjacent
  extend ActiveSupport::Concern

  included do
    define_simple_lookups! :commentable
  end

  module ClassMethods
    # @param [User] user
    # @return [ActiveRecord::Relation<DiscussionScoped>]
    def with_editor_access_for(user)
      return none if user.blank? || user.anonymous?

      return all if user.has_any_admin_access?

      where(arel_editor_access_for(user))
    end

    private

    def arel_editor_access_for(user)
      arel_case(arel_table[:commentable_type]) do |stmt|
        stmt.when("Solution").then(commentable_id_in(Solution.with_editor_access_for(user).select(:id)))
        stmt.when("SolutionDraft").then(commentable_id_in(SolutionDraft.with_editor_access_for(user).select(:id)))
        stmt.when("Provider").then(commentable_id_in(Provider.with_editor_access_for(user).select(:id)))
        stmt.else(false)
      end
    end

    def commentable_id_in(query) = arel_expr_in_query(arel_table[:commentable_id], query)
  end
end
