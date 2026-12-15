# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::CollectionUpdate
    class CollectionUpdate < VOGMutations::Implementation
      use_contract! :collection_update
      use_contract! :mutate_collection

      authorizes! :collection, with: :update?

      # @param [Collection] collection
      # @param [{ Symbol => Object }] attrs
      # @return [void]
      def call(collection:, **attrs)
        assign_attributes!(collection, **attrs)

        persist_model! collection, attach_to: :collection
      end
    end
  end
end
