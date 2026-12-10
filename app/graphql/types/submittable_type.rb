# frozen_string_literal: true

module Types
  module SubmittableType
    include Types::BaseInterface

    description <<~TEXT
    A submittable represents an entity that can be submitted for review, such as a draft or intake.
    TEXT

    field :submission, ::Types::SubmissionType, null: true, authorize_field: { to: :review_submissions?, raise: false } do
      description <<~TEXT
      Submission statistics for the submittable.
      TEXT
    end

    expose_authorization_rule :review_submissions?, <<~TEXT
    Whether the current user can view the submission statistics for this submittable (as well as globally).
    TEXT

    load_association! :submission
  end
end
