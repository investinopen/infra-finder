# frozen_string_literal: true

module Mutations
  # @see Mutations::Implementations::DiscussionReopen
  class DiscussionReopen < Mutations::BaseMutation
    description <<~TEXT
    Reopen a discussion for further interaction.

    Provided primarily for troubleshooting.
    TEXT

    field :discussion, Types::DiscussionType, null: true do
      description <<~TEXT
      The discussion that was reopened.
      TEXT
    end

    argument :discussion_id, ID, loads: ::Types::DiscussionType, required: true do
      description <<~TEXT
      The ID of the discussion to reopen.
      TEXT
    end

    performs_operation! "mutations.implementations.discussion_reopen"
  end
end
