# frozen_string_literal: true

module Types
  # A connection type for {SolutionDraftSubmission}-typed records.
  #
  # @see SolutionDraftSubmission
  # @see ::Types::SolutionDraftSubmissionEdgeType
  # @see ::Types::SolutionDraftSubmissionType
  class SolutionDraftSubmissionConnectionType < Types::BaseConnection
    graphql_name "SolutionDraftSubmissionConnection"

    description <<~TEXT
    A connection type for `SolutionDraftSubmission`.
    TEXT

    edge_type ::Types::SolutionDraftSubmissionEdgeType
  end
end
