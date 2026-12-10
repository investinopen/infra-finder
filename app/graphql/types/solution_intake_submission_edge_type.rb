# frozen_string_literal: true

module Types
  # An edge in a {::Types::SolutionIntakeSubmissionConnectionType} for {SolutionIntakeSubmission}-type records.
  #
  # @see SolutionIntakeSubmission
  # @see ::Types::SolutionIntakeSubmissionConnectionType
  # @see ::Types::SolutionIntakeSubmissionType
  class SolutionIntakeSubmissionEdgeType < Types::BaseEdge
    description <<~TEXT
    An edge in a connection for `SolutionIntakeSubmission`.
    TEXT

    node_type ::Types::SolutionIntakeSubmissionType
  end
end
