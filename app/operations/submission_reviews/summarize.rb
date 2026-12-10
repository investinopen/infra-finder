# frozen_string_literal: true

module SubmissionReviews
  # @see SubmissionReviews::Summarizer
  class Summarize < Support::SimpleServiceOperation
    service_klass SubmissionReviews::Summarizer
  end
end
