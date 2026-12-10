# frozen_string_literal: true

module SubmissionReviews
  # Types related to {SubmissionReviews}s and their associated models.
  module Types
    extend Support::Typespace

    Duration = Instance(::ActiveSupport::Duration)

    SubmittableKind = ::Submittables::Types::Kind
  end
end
