# frozen_string_literal: true

module Types
  # @see SolutionIntakeSubmission
  # @see ::Types::SolutionIntakeSubmissionConnectionType
  # @see ::Types::SolutionIntakeSubmissionEdgeType
  class SolutionIntakeSubmissionType < Types::AbstractModel
    description <<~TEXT
    Submission statistics for a `SolutionIntake`.
    TEXT

    use_direct_connection_and_edge!

    implements ::Types::SubmissionType
  end
end
