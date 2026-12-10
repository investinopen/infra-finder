# frozen_string_literal: true

module Types
  # An edge in a {::Types::SolutionDraftConnectionType} for {SolutionDraft}-type records.
  #
  # @see SolutionDraft
  # @see ::Types::SolutionDraftConnectionType
  # @see ::Types::SolutionDraftType
  class SolutionDraftEdgeType < Types::BaseEdge
    description <<~TEXT
    An edge in a connection for `SolutionDraft`.
    TEXT

    node_type ::Types::SolutionDraftType
  end
end
