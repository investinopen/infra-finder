# frozen_string_literal: true

module Mutations
  # @see Mutations::Implementations::CommentUpdate
  class CommentUpdate < Mutations::MutateComment
    description <<~TEXT
    Update a single `Comment` record.
    TEXT

    argument :comment_id, ID, loads: Types::CommentType, required: true do
      description <<~TEXT
      The comment to update.
      TEXT
    end

    performs_operation! "mutations.implementations.comment_update"
  end
end
