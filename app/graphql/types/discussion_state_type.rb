# frozen_string_literal: true

module Types
  # @see ::Discussion
  # @see ::DiscussionTransition
  # @see ::Discussions::StateMachine
  class DiscussionStateType < Types::BaseEnum
    description <<~TEXT
    The current state of a `Discussion`.
    TEXT

    value "PENDING", value: "pending" do
      description <<~TEXT
      The discussion is in the `pending` state.
      TEXT
    end

    value "RESOLVED", value: "resolved" do
      description <<~TEXT
      The discussion is in the `resolved` state.

      Discussions can be reopened automatically by commenting in them.
      TEXT
    end

    value "REOPENED", value: "reopened" do
      description <<~TEXT
      The discussion is in the `reopened` state.

      Discussions can be resolved by any involved parties.
      TEXT
    end
  end
end
