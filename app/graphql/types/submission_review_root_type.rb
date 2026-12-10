# frozen_string_literal: true

module Types
  # @see SubmissionReviews::Root
  class SubmissionReviewRootType < Types::BaseObject
    description <<~TEXT
    A container for aggregated submission review statistics.
    TEXT

    field :draft, Types::SubmissionReviewSummaryType, null: false, authorize_field: { to: :show? } do
      description <<~TEXT
      Aggregated submission review statistics for draft submissions.
      TEXT

      argument :since, ::GraphQL::Types::ISO8601DateTime, required: false do
        description <<~TEXT
        Only include draft submissions since this date and time.
        TEXT
      end
    end

    field :intake, Types::SubmissionReviewSummaryType, null: false, authorize_field: { to: :show? } do
      description <<~TEXT
      Aggregated submission review statistics for intake submissions.
      TEXT

      argument :since, ::GraphQL::Types::ISO8601DateTime, required: false do
        description <<~TEXT
        Only include intake submissions since this date and time.
        TEXT
      end
    end
  end
end
