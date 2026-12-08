# frozen_string_literal: true

module Mutations
  # @see Mutations::Implementations::CommentCreate
  class CommentCreate < Mutations::MutateComment
    description <<~TEXT
    Comment on a record. Users subscribed to comment notifications who can see the record are emailed.
    TEXT

    argument :commentable_id, ID, loads: Types::CommentableType, required: true do
      description <<~TEXT
      The record to comment on.

      `canComment` on the record says whether the viewer may.
      TEXT
    end

    argument :property_reference, Types::PropertyReferenceInputType, required: false, transient: true do
      description <<~TEXT
      The name or slug of the property reference being commented on, if applicable.
      TEXT
    end

    performs_operation! "mutations.implementations.comment_create"
  end
end
