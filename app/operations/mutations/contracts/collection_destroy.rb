# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::CollectionDestroy
    # @see Mutations::Implementations::CollectionDestroy
    class CollectionDestroy < VOGMutations::Contract
      json do
        required(:collection).value(:collection)
      end
    end
  end
end
