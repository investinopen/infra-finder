# frozen_string_literal: true

module Mutations
  # @see Mutations::Implementations::CollectionAddSolutions
  class CollectionAddSolutions < Mutations::BaseMutation
    description <<~TEXT
    Add solutions to a collection. Solutions that are already in it are left as they are.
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
      The solutions to add.
      TEXT
    end

    performs_operation! "mutations.implementations.collection_add_solutions"
  end
end
