# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::DiscussionReopen
    class DiscussionReopen < VOGMutations::Implementation
      use_contract! :discussion_reopen

      authorizes! :discussion, with: :reopen?

      # @param [Discussion] discussion
      # @param [{ Symbol => Object }] args
      # @return [void]
      def call(discussion:, **args)
        with_attached_result! :discussion, discussion.reopen
      end
    end
  end
end
