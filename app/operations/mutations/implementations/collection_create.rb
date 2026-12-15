# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::CollectionCreate
    class CollectionCreate < VOGMutations::Implementation
      use_contract! :collection_create
      use_contract! :mutate_collection

      authorizes! :collection, with: :create?

      # @param [Collection] collection
      # @param [{ Symbol => Object }] attrs
      # @return [void]
      def call(collection:, **attrs)
        assign_attributes!(collection, **attrs)

        persist_model! collection, attach_to: :collection
      end

      before_prepare def initialize_collection!
        args[:collection] = Collection.new
      end
    end
  end
end
