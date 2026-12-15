# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::CollectionDestroy
    class CollectionDestroy < VOGMutations::Implementation
      use_contract! :collection_destroy

      authorizes! :collection, with: :destroy?

      # @param [Collection] collection
      # @return [void]
      def call(collection:)
        destroy_model! collection, auth: true
      end
    end
  end
end
