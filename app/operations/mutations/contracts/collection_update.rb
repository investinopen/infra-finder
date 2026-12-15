# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::CollectionUpdate
    # @see Mutations::Implementations::CollectionUpdate
    class CollectionUpdate < VOGMutations::Contract
      json do
        required(:collection).value(:collection)
      end
    end
  end
end
