# frozen_string_literal: true

module Resolvers
  # A resolver for a {Collection}.
  #
  # @see Collection
  # @see Types::CollectionType
  class CollectionResolver < AbstractResolver
    include Resolvers::Enhancements::PageBasedPagination
    include Resolvers::OrderedAsCollection

    applies_policy_scope!

    type ::Types::CollectionType.connection_type, null: false

    resolves_model! ::Collection

    filters_with! ::Filtering::Scopes::Collections
  end
end
