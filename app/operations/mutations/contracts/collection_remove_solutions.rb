# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::CollectionRemoveSolutions
    # @see Mutations::Implementations::CollectionRemoveSolutions
    class CollectionRemoveSolutions < VOGMutations::Contract
      json do
        required(:collection).value(:collection)
        required(:solutions).filled(:solutions)
      end
    end
  end
end
