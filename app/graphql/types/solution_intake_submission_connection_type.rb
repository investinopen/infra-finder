# frozen_string_literal: true

module Types
  # A connection type for {SolutionIntakeSubmission}-typed records.
  #
  # @see SolutionIntakeSubmission
  # @see ::Types::SolutionIntakeSubmissionEdgeType
  # @see ::Types::SolutionIntakeSubmissionType
  class SolutionIntakeSubmissionConnectionType < Types::BaseConnection
    graphql_name "SolutionIntakeSubmissionConnection"

    description <<~TEXT
    A connection type for `SolutionIntakeSubmission`.
    TEXT

    edge_type ::Types::SolutionIntakeSubmissionEdgeType
  end
end
