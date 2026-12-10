# frozen_string_literal: true

module Types
  # @see SolutionDraftSubmission
  # @see ::Types::SolutionDraftSubmissionConnectionType
  # @see ::Types::SolutionDraftSubmissionEdgeType
  class SolutionDraftSubmissionType < Types::AbstractModel
    description <<~TEXT
    A database-backed model.
    TEXT

    use_direct_connection_and_edge!

    implements ::Types::SubmissionType
  end
end
