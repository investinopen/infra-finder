# frozen_string_literal: true

module Discussions
  # The state machine governing a {Discussion}'s state transitions.
  #
  # @see Discussion
  # @see DiscussionTransition
  # @see ::Types::DiscussionStateType
  class StateMachine
    include Statesman::Machine

    state :pending, initial: true
    state :resolved
    state :reopened

    transition from: :pending, to: :resolved

    transition from: :resolved, to: :reopened

    transition from: :reopened, to: :resolved

    after_transition do |record, transition|
      columns = {
        state: transition.to_state,
      }

      columns[:last_reopened_at] = transition.created_at if transition.to_state == "reopened"
      columns[:last_resolved_at] = transition.created_at if transition.to_state == "resolved"

      record.update_columns(columns)
    end
  end
end
