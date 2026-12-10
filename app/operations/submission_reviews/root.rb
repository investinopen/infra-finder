# frozen_string_literal: true

module SubmissionReviews
  class Root
    include SubmissionReviews::Authorized
    include InfraFinder::Deps[
      summarize: "submission_reviews.summarize"
    ]

    # @param [Time, nil] since
    # @return [SubmissionReviews::Summary]
    def draft(**) = summarize.(:draft, **).value!

    # @param [Time, nil] since
    # @return [SubmissionReviews::Summary]
    def intake(**) = summarize.(:intake, **).value!
  end
end
