# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::CommentUpdate
    class CommentUpdate < VOGMutations::Implementation
      use_contract! :comment_update
      use_contract! :mutate_comment

      authorizes! :comment, with: :update?

      # @param [Comment] comment
      # @param [{ Symbol => Object }] attrs
      # @return [void]
      def call(comment:, **attrs)
        assign_attributes!(comment, **attrs)

        comment.edited = true
        comment.admin_edited = true if current_user.has_any_admin_access?

        persist_model! comment, attach_to: :comment

        attach! :discussion, comment.reload_discussion
      end
    end
  end
end
