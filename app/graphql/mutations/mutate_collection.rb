# frozen_string_literal: true

module Mutations
  # @abstract
  # @see Mutations::CollectionCreate
  # @see Mutations::CollectionUpdate
  class MutateCollection < Mutations::BaseMutation
    description <<~TEXT
    A base mutation that is used to share fields between `collectionCreate` and `collectionUpdate`.
    TEXT

    field :collection, Types::CollectionType, null: true do
      description <<~TEXT
      The newly-modified collection, if successful.
      TEXT
    end

    argument :name, String, required: false do
      description "The collection's name."
    end

    argument :description, String, required: false do
      description "What the collection is for, shown on its public page."
    end

    argument :publication, ::Types::PublicationType, required: false do
      description "Whether the collection is published. New collections are unpublished by default."
    end
  end
end
