# frozen_string_literal: true

module Resolvers
  # A resolver for a {DiscussionSummary}.
  #
  # @see DiscussionSummary
  # @see Types::DiscussionSummaryType
  class DiscussionSummaryResolver < AbstractResolver
    include Resolvers::Enhancements::PageBasedPagination
    include Resolvers::OrderedAsDiscussionSummary

    applies_policy_scope!

    type ::Types::DiscussionSummaryType.connection_type, null: false

    resolves_model! ::DiscussionSummary

    filters_with! ::Filtering::Scopes::DiscussionSummaries
  end
end
