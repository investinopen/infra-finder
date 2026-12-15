# frozen_string_literal: true

module Mutations
  # @see Mutations::Implementations::CollectionCreate
  class CollectionCreate < Mutations::MutateCollection
    description <<~TEXT
    Create a single `Collection` record.
    TEXT

    argument :name, String, required: true do
      description "The collection's name."
    end

    performs_operation! "mutations.implementations.collection_create"
  end
end
