# frozen_string_literal: true

module Mutations
  # @see Mutations::Implementations::CollectionUpdate
  class CollectionUpdate < Mutations::MutateCollection
    description <<~TEXT
    Update a single `Collection` record.
    TEXT

    argument :collection_id, ID, loads: Types::CollectionType, required: true do
      description <<~TEXT
      The collection to update.
      TEXT
    end

    performs_operation! "mutations.implementations.collection_update"
  end
end
