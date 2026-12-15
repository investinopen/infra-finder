# frozen_string_literal: true

module Mutations
  # @see Mutations::Implementations::CollectionRemoveSolutions
  class CollectionRemoveSolutions < Mutations::BaseMutation
    description <<~TEXT
    Remove solutions from a collection. Solutions that are not in it are ignored.
    TEXT

    field :collection, Types::CollectionType, null: true do
      description <<~TEXT
      The collection, if successful.
      TEXT
    end

    argument :collection_id, ID, loads: Types::CollectionType, required: true do
      description <<~TEXT
      The collection to change.
      TEXT
    end

    argument :solution_ids, [ID, { null: false }], loads: Types::SolutionType, required: true do
      description <<~TEXT
      The solutions to remove.
      TEXT
    end

    performs_operation! "mutations.implementations.collection_remove_solutions"
  end
end
