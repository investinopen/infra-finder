# frozen_string_literal: true

module Types
  # @see SubmissionReviews::Root
  module QueriesSubmissionReviews
    include Types::BaseInterface

    description <<~TEXT
    An interface for querying data related to submission reviews.
    TEXT

    field :submission_reviews, Types::SubmissionReviewRootType, null: true, preauthorize: { to: :index?, with: SubmissionReviewPolicy, raise: false } do
      description <<~TEXT
      A container for aggregated submission review statistics.
      TEXT
    end

    expose_authorization_rule :review_submissions?, <<~TEXT, with: SubmissionReviewPolicy
    Determines if the current user can review submissions.
    TEXT

    # @return [SubmissionReviews::Root]
    def submission_reviews
      InfraFinder::Container["submission_reviews.root"]
    end
  end
end
