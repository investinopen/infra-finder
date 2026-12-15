# frozen_string_literal: true

module Mutations
  # @see Mutations::Implementations::CollectionDestroy
  class CollectionDestroy < Mutations::BaseMutation
    description <<~TEXT
    Destroy a single `Collection` record.
    TEXT

    argument :collection_id, ID, loads: Types::CollectionType, required: true do
      description <<~TEXT
      The collection to destroy.
      TEXT
    end

    performs_operation! "mutations.implementations.collection_destroy", destroy: true
  end
end
