# frozen_string_literal: true

module Types
  # @see Discussion
  class DiscussionType < Types::AbstractModel
    description <<~TEXT
    A discussion represents a conversation thread, typically associated with a commentable entity such as a solution or provider.
    TEXT

    implements ::Types::DiscussionScopedType

    field :state, ::Types::DiscussionStateType, null: false do
      description <<~TEXT
      The current state of this discussion.
      TEXT
    end

    field :comments_count, Int, null: false do
      description <<~TEXT
      The number of comments on this discussion.
      TEXT
    end

    field :last_commented_at, ::GraphQL::Types::ISO8601DateTime, null: true do
      description <<~TEXT
      The timestamp of the last created comment on this discussion.
      TEXT
    end

    field :last_reopened_at, ::GraphQL::Types::ISO8601DateTime, null: true do
      description <<~TEXT
      The timestamp of the last time this discussion was reopened.
      TEXT
    end

    field :last_resolved_at, ::GraphQL::Types::ISO8601DateTime, null: true do
      description <<~TEXT
      The timestamp of the last time this discussion was resolved.
      TEXT
    end

    field :comments, resolver: ::Resolvers::CommentResolver do
      description <<~TEXT
      The list of comments for this discussion.
      TEXT
    end

    field :transitions, resolver: ::Resolvers::DiscussionTransitionResolver do
      description <<~TEXT
      The list of state transitions for this discussion.
      TEXT
    end

    expose_authorization_rule :reopen?, <<~TEXT
    Whether the current user is authorized to reopen this discussion.

    Reopening is idempotent, so if it is already in an open state, it will be a no-op.
    TEXT

    expose_authorization_rule :resolve?, <<~TEXT
    Whether the current user is authorized to resolve this discussion.

    Resolving is idempotent, so if it is already in a resolved state, it will be a no-op.
    TEXT
  end
end
