# frozen_string_literal: true

module Types
  # @see DiscussionSummary
  class DiscussionSummaryType < Types::AbstractModel
    description <<~TEXT
    A summary of discussions and comments on a `Commentable`.
    TEXT

    field :commentable, "::Types::CommentableType", null: false do
      description <<~TEXT
      The commentable entity associated with the discussion summary.
      TEXT
    end

    field :state, ::Types::DiscussionSummaryStateType, null: false do
      description <<~TEXT
      The state of the discussion summary, indicating whether there are active discussions.
      TEXT
    end

    field :target, ::Types::DiscussionTargetType, null: false do
      description <<~TEXT
      The target of the discussion summary, typically the associated record.
      TEXT
    end

    field :comments_count, Int, null: false do
      description <<~TEXT
      The total number of comments made on the associated record across all discussions.
      TEXT
    end

    field :general_comments_count, Int, null: false do
      description <<~TEXT
      The total number of general comments made on the associated record across all discussions.
      TEXT
    end

    field :property_comments_count, Int, null: false do
      description <<~TEXT
      The total number of property-specific comments made on the associated record across all discussions.
      TEXT
    end

    field :active_discussions_count, Int, null: false do
      description <<~TEXT
      The total number of active discussions on the associated record.
      TEXT
    end

    field :pending_discussions_count, Int, null: false do
      description <<~TEXT
      The total number of pending discussions on the associated record.
      TEXT
    end

    field :resolved_discussions_count, Int, null: false do
      description <<~TEXT
      The total number of resolved discussions on the associated record.
      TEXT
    end

    field :reopened_discussions_count, Int, null: false do
      description <<~TEXT
      The total number of reopened discussions on the associated record.
      TEXT
    end

    field :last_commented_at, GraphQL::Types::ISO8601DateTime, null: true do
      description <<~TEXT
      The timestamp of the last comment made on the associated record across all discussions.
      TEXT
    end

    field :last_resolved_at, GraphQL::Types::ISO8601DateTime, null: true do
      description <<~TEXT
      The timestamp of the last resolved discussion on the associated record.
      TEXT
    end

    field :last_reopened_at, GraphQL::Types::ISO8601DateTime, null: true do
      description <<~TEXT
      The timestamp of the last reopened discussion on the associated record.
      TEXT
    end

    load_association! :commentable
  end
end
