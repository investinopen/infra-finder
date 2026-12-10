# frozen_string_literal: true

module Types
  # An edge in a {::Types::SolutionIntakeConnectionType} for {SolutionIntake}-type records.
  #
  # @see SolutionIntake
  # @see ::Types::SolutionIntakeConnectionType
  # @see ::Types::SolutionIntakeType
  class SolutionIntakeEdgeType < Types::BaseEdge
    description <<~TEXT
    An edge in a connection for `SolutionIntake`.
    TEXT

    node_type ::Types::SolutionIntakeType
  end
end
