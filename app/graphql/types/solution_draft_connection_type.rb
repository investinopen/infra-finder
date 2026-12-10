# frozen_string_literal: true

module Types
  # A connection type for {SolutionDraft}-typed records.
  #
  # @see SolutionDraft
  # @see ::Types::SolutionDraftEdgeType
  # @see ::Types::SolutionDraftType
  class SolutionDraftConnectionType < Types::BaseConnection
    graphql_name "SolutionDraftConnection"

    description <<~TEXT
    A connection type for `SolutionDraft`.
    TEXT

    edge_type ::Types::SolutionDraftEdgeType
  end
end
