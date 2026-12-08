# frozen_string_literal: true

module Types
  # A connection type for {DiscussionTransition}-typed records.
  #
  # @see DiscussionTransition
  # @see ::Types::DiscussionTransitionEdgeType
  # @see ::Types::DiscussionTransitionType
  class DiscussionTransitionConnectionType < Types::BaseConnection
    graphql_name "DiscussionTransitionConnection"

    description <<~TEXT
    A connection type for `DiscussionTransition`.
    TEXT

    edge_type ::Types::DiscussionTransitionEdgeType
  end
end
