# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::MutateCollection
    class MutateCollection < VOGMutations::Contract
      json do
        optional(:name).filled(:string)
        optional(:description).maybe(:string)
        optional(:publication).filled(:string)
      end
    end
  end
end
