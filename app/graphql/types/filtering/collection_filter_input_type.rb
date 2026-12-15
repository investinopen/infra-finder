# frozen_string_literal: true

module Types
  module Filtering
    # @see ::Filtering::Scopes::Collections
    class CollectionFilterInputType < ::Types::FilterScopeInputObject
      description <<~TEXT
      Filtering options for `Collection` records.
      TEXT

      inherit_from!(::Filtering::Scopes::Collections)

      argument :name_search, ::Types::SearchQueryInputType, required: false do
        description <<~TEXT
        Perform a full-text search with the provided query.
        TEXT
      end

      argument :created_at, ::Types::FilterMatchTimeInputType, required: false do
        description <<~TEXT
        Filter the model's `created_at` with time constraints.
        TEXT
      end

      argument :updated_at, ::Types::FilterMatchTimeInputType, required: false do
        description <<~TEXT
        Filter the model's `updated_at` with time constraints.
        TEXT
      end
    end
  end
end
