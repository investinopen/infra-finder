# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::DiscussionResolve
    class DiscussionResolve < VOGMutations::Implementation
      use_contract! :discussion_resolve

      authorizes! :discussion, with: :resolve?

      # @param [Discussion] discussion
      # @param [{ Symbol => Object }] args
      # @return [void]
      def call(discussion:, **args)
        with_attached_result! :discussion, discussion.resolve
      end
    end
  end
end
