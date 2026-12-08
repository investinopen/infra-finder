# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::DiscussionResolve
    # @see Mutations::Implementations::DiscussionResolve
    class DiscussionResolve < VOGMutations::Contract
      json do
        required(:discussion).value(:discussion)
      end
    end
  end
end
