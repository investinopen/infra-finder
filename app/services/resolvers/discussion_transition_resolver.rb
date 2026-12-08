# frozen_string_literal: true

module Resolvers
  # A resolver for a {DiscussionTransition}.
  #
  # @see Discussion
  # @see DiscussionTransition
  # @see ::Types::DiscussionTransitionType
  class DiscussionTransitionResolver < AbstractResolver
    include Resolvers::Enhancements::PageBasedPagination

    applies_policy_scope!

    type ::Types::DiscussionTransitionType.connection_type, null: false

    resolves_model! ::DiscussionTransition do
      object.discussion_transitions.in_graphql_order
    end
  end
end
