# frozen_string_literal: true

module Types
  # @see Collection
  class CollectionType < Types::AbstractModel
    description <<~TEXT
    A named group of solutions, curated by admins and shown on its own public page.
    TEXT

    field :name, String, null: false do
      description "The collection's name."
    end

    field :description, String, null: true do
      description "What the collection is for, shown on its public page."
    end

    field :url_slug, String, null: false, method: :slug do
      description "The collection's human-readable slug, as used in public URLs."
    end

    field :publication, ::Types::PublicationType, null: false do
      description "Whether the collection is published. Only a published collection has a public page."
    end

    field :published_at, GraphQL::Types::ISO8601DateTime, null: true do
      description "When the collection was last published."
    end

    field :solutions_count, Integer, null: false do
      description "The number of solutions in this collection, whether or not they are published."
    end

    field :solutions, resolver: ::Resolvers::SolutionResolver do
      description "The solutions in this collection, whether or not they are published."
    end
  end
end
