# frozen_string_literal: true

# The transition model for {Discussion}s.
#
# @see Discussion
# @see Discussions::StateMachine
# @see Types::DiscussionStateType
# @see Types::DiscussionTransitionType
class DiscussionTransition < ApplicationRecord
  include Support::StatesmanHelpers::Transition
  include CommonTransition

  stateful_enum! :discussion_state

  belongs_to :discussion, inverse_of: :discussion_transitions

  belongs_to :initiator, optional: true, polymorphic: true

  owner_association_name :discussion

  transitions_association_name :discussion_transitions
end
