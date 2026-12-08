# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::CommentCreate
    class CommentCreate < VOGMutations::Implementation
      use_contract! :comment_create

      authorizes! :commentable, with: :comment?

      authorizes! :comment, with: :create?

      # @param [Comment] comment
      # @param [{ Symbol => Object }] attrs
      # @return [void]
      def call(comment:, **attrs)
        assign_attributes!(comment, **attrs)

        persist_model! comment, attach_to: :comment

        check_result! call_operation("admin.notify_comment", comment, verb: :create)

        attach! :discussion, comment.reload_discussion
      end

      before_prepare def initialize_comment!
        opts = args.slice(:commentable, :property_reference)

        opts[:user] = current_user unless current_user.anonymous?

        args[:comment] = Comment.new(**opts)
      end
    end
  end
end
