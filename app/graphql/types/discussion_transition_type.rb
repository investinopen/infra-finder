# frozen_string_literal: true

module Types
  # @see DiscussionTransition
  # @see ::Types::DiscussionTransitionConnectionType
  # @see ::Types::DiscussionTransitionEdgeType
  class DiscussionTransitionType < Types::AbstractModel
    description <<~TEXT
    A transition for a `Discussion`.
    TEXT

    use_direct_connection_and_edge!

    implements ::Types::CommonTransitionType

    field :from_state, Types::DiscussionStateType, null: true do
      description <<~TEXT
      The state that the discussion is transitioning from. This will be null if the submission target is being created.
      TEXT
    end

    field :to_state, Types::DiscussionStateType, null: false do
      description <<~TEXT
      The state that the discussion is transitioning to.
      TEXT
    end
  end
end
