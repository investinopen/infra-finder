# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::DiscussionReopen
    # @see Mutations::Implementations::DiscussionReopen
    class DiscussionReopen < VOGMutations::Contract
      json do
        required(:discussion).value(:discussion)
      end
    end
  end
end
