# frozen_string_literal: true

module Resolvers
  # A resolver for a {Discussion}.
  #
  # @see Discussion
  # @see Types::DiscussionType
  class DiscussionResolver < AbstractResolver
    include Resolvers::Enhancements::PageBasedPagination
    include Resolvers::OrderedAsDiscussion

    applies_policy_scope!

    type ::Types::DiscussionType.connection_type, null: false

    resolves_model! ::Discussion

    filters_with! ::Filtering::Scopes::Discussions
  end
end
