# frozen_string_literal: true

module Types
  # @see Commentable
  module CommentableType
    include Types::BaseInterface

    description <<~TEXT
    A record that admins and editors can leave comments on.
    TEXT

    field :comments, resolver: ::Resolvers::CommentResolver do
      description <<~TEXT
      The comments on this record that the viewer may see.
      TEXT
    end

    field :discussions, resolver: ::Resolvers::DiscussionResolver do
      description <<~TEXT
      The discussion threads on this record that the viewer may see.
      TEXT
    end

    field :discussion_summary, "::Types::DiscussionSummaryType", null: true do
      description <<~TEXT
      The summary of discussions for this record that the viewer may see.
      TEXT
    end

    field :can_create_comment, Boolean, null: false, deprecation_reason: "Use `canComment`." do
      description "Whether the viewer may comment on this record. Used by the `commentCreate` mutation."
    end

    expose_authorization_rule :discuss?, <<~TEXT
    Whether the viewer may discuss / view discussion threads for this record.
    TEXT

    expose_authorization_rule :comment?, <<~TEXT
    Whether the viewer may comment on any of this record's discussions.
    TEXT

    # @return [Boolean]
    def can_create_comment = false
  end
end
