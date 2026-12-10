# frozen_string_literal: true

module Types
  # A connection type for {SolutionIntake}-typed records.
  #
  # @see SolutionIntake
  # @see ::Types::SolutionIntakeEdgeType
  # @see ::Types::SolutionIntakeType
  class SolutionIntakeConnectionType < Types::BaseConnection
    graphql_name "SolutionIntakeConnection"

    description <<~TEXT
    A connection type for `SolutionIntake`.
    TEXT

    edge_type ::Types::SolutionIntakeEdgeType
  end
end
