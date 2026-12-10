# frozen_string_literal: true

module Types
  # @see ::Submission
  module SubmissionType
    include Types::BaseInterface

    description <<~TEXT
    A submission record represents statistics about a `Submittable` (i.e. draft, intake) record's lifecycle.
    TEXT

    field :submittable_kind, ::Types::SubmittableKindType, null: false do
      description <<~TEXT
      The kind of submittable (e.g., draft, intake).
      TEXT
    end

    field :revision_cycles_count, Integer, null: false do
      description <<~TEXT
      The number of times the submittable went back for revisions.
      TEXT
    end

    field :submissions_count, Integer, null: false do
      description <<~TEXT
      The number of times the submittable was submitted for review.
      TEXT
    end

    field :in_review_duration, ::GraphQL::Types::ISO8601Duration, null: false do
      description <<~TEXT
      The total duration the submittable spent in the `IN_REVIEW` state so far.
      TEXT
    end

    field :approved_duration, ::GraphQL::Types::ISO8601Duration do
      description <<~TEXT
      The total time it took to get from creation to approval.

      This value is only set once the submittable has been approved.
      TEXT
    end

    field :rejected_duration, ::GraphQL::Types::ISO8601Duration do
      description <<~TEXT
      The total time it took to get from creation to rejection.

      This value is only set once the submittable has been rejected.
      TEXT
    end

    field :resolved_duration, ::GraphQL::Types::ISO8601Duration do
      description <<~TEXT
      The total time it took to get from creation to resolution (either `REJECTED` OR `APPROVED`).

      This value is only set once the submittable has been resolved.
      TEXT
    end

    field :overall_wait_duration, ::GraphQL::Types::ISO8601Duration do
      description <<~TEXT
      The total duration the submittable has spent waiting for review.

      This value is live, representing `waitDuration + inReviewDuration`, and is only set when `state` is `IN_REVIEW`.
      TEXT
    end

    field :wait_duration, ::GraphQL::Types::ISO8601Duration do
      description <<~TEXT
      The total duration that the submittable has spent waiting since the last time it was submitted.

      This value is live and only set when `state` is `IN_REVIEW`.
      TEXT
    end

    field :first_submitted_at, ::GraphQL::Types::ISO8601DateTime do
      description <<~TEXT
      The timestamp of when the submittable was first submitted for review.
      TEXT
    end

    field :submitted_at, ::GraphQL::Types::ISO8601DateTime do
      description <<~TEXT
      The timestamp of when the submittable was _last_ submitted for review.

      `firstSubmittedAt` may differ.
      TEXT
    end

    field :approved_at, ::GraphQL::Types::ISO8601DateTime do
      description <<~TEXT
      The timestamp of when the submittable was approved.

      This value is only set once the submittable has been approved.
      TEXT
    end

    field :rejected_at, ::GraphQL::Types::ISO8601DateTime do
      description <<~TEXT
      The timestamp of when the submittable was rejected.

      This value is only set once the submittable has been rejected.
      TEXT
    end

    field :resolved_at, ::GraphQL::Types::ISO8601DateTime do
      description <<~TEXT
      The timestamp of when the submittable was resolved (either `REJECTED` OR `APPROVED`).

      This value is only set once the submittable has been resolved.
      TEXT
    end

    field :last_transition_at, ::GraphQL::Types::ISO8601DateTime do
      description <<~TEXT
      The timestamp of the last (non-initial) state transition for the submittable.

      This value is only set once the submittable has undergone at least one state transition.
      TEXT
    end
  end
end
