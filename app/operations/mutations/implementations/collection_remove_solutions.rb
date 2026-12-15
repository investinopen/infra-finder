# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::CollectionRemoveSolutions
    class CollectionRemoveSolutions < VOGMutations::Implementation
      use_contract! :collection_remove_solutions

      authorizes! :collection, with: :update?

      # @param [Collection] collection
      # @param [<Solution>] solutions
      # @return [void]
      def call(collection:, solutions:)
        collection.remove_solutions!(solutions)

        attach! :collection, collection.reload
      end
    end
  end
end
