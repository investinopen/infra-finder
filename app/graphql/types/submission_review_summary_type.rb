# frozen_string_literal: true

module Types
  # @see SubmissionReviews::Summary
  class SubmissionReviewSummaryType < Types::BaseObject
    description <<~TEXT
    Aggregated statistics that summarize submission review lifecycles for a given `SubmittableKind`.
    TEXT

    field :kind, Types::SubmittableKindType, null: false do
      description <<~TEXT
      The kind of `Submittable` entity this statistic pertains to.
      TEXT
    end

    field :since, ::GraphQL::Types::ISO8601DateTime do
      description <<~TEXT
      The timestamp from which these statistics are being calculated, provided for reference.

      When blank, it indicates that it is calculating for all time.
      TEXT
    end

    field :first_submitted_at, ::GraphQL::Types::ISO8601DateTime do
      description <<~TEXT
      The timestamp of the first / oldest active transition to `IN_REVIEW` for this kind.
      TEXT
    end

    field :last_submitted_at, ::GraphQL::Types::ISO8601DateTime do
      description <<~TEXT
      The timestamp of the most recent active transition to `IN_REVIEW` for this kind.
      TEXT
    end

    field :in_review_count, Integer, null: false do
      description <<~TEXT
      The number of submissions currently `IN_REVIEW`.
      TEXT
    end

    field :in_review_resolved_duration, ::GraphQL::Types::ISO8601Duration do
      description <<~TEXT
      The average time submissions have spent in review for all resolved (`APPROVED` / `REJECTED`) submissions.

      It is based upon `resolvedSince`

      This does not factor in currently pending submissions.
      TEXT
    end

    field :wait_duration, ::GraphQL::Types::ISO8601Duration do
      description <<~TEXT
      The average time submissions have spent waiting for review.

      When null, there are no submissions currently waiting.
      TEXT
    end

    field :overall_wait_duration, ::GraphQL::Types::ISO8601Duration do
      description <<~TEXT
      The average total wait duration for submissions.

      This takes into account previous `IN_REVIEW` durations as well.

      When null, there are no submissions currently waiting.
      TEXT
    end
  end
end
