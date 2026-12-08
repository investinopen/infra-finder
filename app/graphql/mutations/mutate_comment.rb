# frozen_string_literal: true

module Mutations
  # @abstract
  # @see Mutations::CommentCreate
  # @see Mutations::CommentUpdate
  class MutateComment < Mutations::BaseMutation
    description <<~TEXT
    A base mutation that is used to share fields between `commentCreate` and `commentUpdate`.
    TEXT

    field :comment, Types::CommentType, null: true do
      description <<~TEXT
      The newly-modified comment, if successful.
      TEXT
    end

    field :discussion, Types::DiscussionType, null: true do
      description <<~TEXT
      The discussion associated with the comment, if available.
      TEXT
    end

    argument :body, String, required: true do
      description <<~TEXT
      The text of the comment.
      TEXT
    end
  end
end
