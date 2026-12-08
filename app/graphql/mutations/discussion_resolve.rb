# frozen_string_literal: true

module Mutations
  # @see Mutations::Implementations::DiscussionResolve
  class DiscussionResolve < Mutations::BaseMutation
    description <<~TEXT
    Resolve a discussion for now.

    A discussion can be reopened by commenting on the subject again.
    TEXT

    field :discussion, Types::DiscussionType, null: true do
      description <<~TEXT
      The discussion that was resolved.
      TEXT
    end

    argument :discussion_id, ID, loads: ::Types::DiscussionType, required: true do
      description <<~TEXT
      The ID of the discussion to resolve.
      TEXT
    end

    performs_operation! "mutations.implementations.discussion_resolve"
  end
end
