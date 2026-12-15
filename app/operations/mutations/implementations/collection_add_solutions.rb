# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::CollectionAddSolutions
    class CollectionAddSolutions < VOGMutations::Implementation
      use_contract! :collection_add_solutions

      authorizes! :collection, with: :update?

      # @param [Collection] collection
      # @param [<Solution>] solutions
      # @return [void]
      def call(collection:, solutions:)
        collection.add_solutions!(solutions)

        attach! :collection, collection.reload
      end
    end
  end
end
