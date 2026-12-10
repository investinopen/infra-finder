# frozen_string_literal: true

module Types
  # An edge in a {::Types::SolutionDraftSubmissionConnectionType} for {SolutionDraftSubmission}-type records.
  #
  # @see SolutionDraftSubmission
  # @see ::Types::SolutionDraftSubmissionConnectionType
  # @see ::Types::SolutionDraftSubmissionType
  class SolutionDraftSubmissionEdgeType < Types::BaseEdge
    description <<~TEXT
    An edge in a connection for `SolutionDraftSubmission`.
    TEXT

    node_type ::Types::SolutionDraftSubmissionType
  end
end
