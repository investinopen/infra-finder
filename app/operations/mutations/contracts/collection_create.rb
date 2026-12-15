# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::CollectionCreate
    # @see Mutations::Implementations::CollectionCreate
    class CollectionCreate < VOGMutations::Contract
      json do
        required(:name).filled(:string)
      end
    end
  end
end
