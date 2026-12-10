# frozen_string_literal: true

module SubmissionReviews
  # @see ::Types::SubmissionReviewSummaryType
  class Summary < Support::FlexibleStruct
    include SubmissionReviews::Authorized

    attribute :kind, Types::SubmittableKind

    attribute? :since, Types::Time.optional

    attribute? :first_submitted_at, Types::Time.optional
    attribute? :last_submitted_at, Types::Time.optional
    attribute? :in_review_count, Types::Integer.default(0).fallback(0)
    attribute? :in_review_resolved_duration, SubmissionReviews::Types::Duration.optional

    attribute? :wait_duration, SubmissionReviews::Types::Duration.optional
    attribute? :overall_wait_duration, SubmissionReviews::Types::Duration.optional
  end
end
