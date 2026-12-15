# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::CollectionAddSolutions
    # @see Mutations::Implementations::CollectionAddSolutions
    class CollectionAddSolutions < VOGMutations::Contract
      json do
        required(:collection).value(:collection)
        required(:solutions).filled(:solutions)
      end
    end
  end
end
