# frozen_string_literal: true

module Types
  # An edge in a {::Types::DiscussionTransitionConnectionType} for {DiscussionTransition}-type records.
  #
  # @see DiscussionTransition
  # @see Types::DiscussionTransitionConnectionType
  # @see Types::DiscussionTransitionType
  class DiscussionTransitionEdgeType < Types::BaseEdge
    description <<~TEXT
    An edge in a connection for `DiscussionTransition`.
    TEXT

    node_type ::Types::DiscussionTransitionType
  end
end
