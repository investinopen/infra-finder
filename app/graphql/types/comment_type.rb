# frozen_string_literal: true

module Types
  # @see Comment
  class CommentType < Types::AbstractModel
    description <<~TEXT
    A comment left by an admin or editor on a record.
    TEXT

    implements Types::DiscussionScopedType

    field :identity, Types::CommenterIdentityType, null: false do
      description <<~TEXT
      The identity of the commenter.
      TEXT
    end

    field :discussion, "::Types::DiscussionType", null: false do
      description <<~TEXT
      The discussion this comment belongs to.
      TEXT
    end

    field :body, String, null: false do
      description "The text of the comment."
    end

    field :admin_edited, Boolean, null: false do
      description "Whether the comment has been edited by an admin."
    end

    field :edited, Boolean, null: false do
      description "Whether the comment has been edited."
    end

    field :author, "::Types::UserType", null: true, deprecation_reason: "Use user." do
      description "The user who wrote the comment."
    end

    field :user, "::Types::UserType", null: true do
      description <<~TEXT
      The user who wrote the comment.
      TEXT
    end

    load_association! :discussion

    load_association! :user

    alias author user
  end
end
