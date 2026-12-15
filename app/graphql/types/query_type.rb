# frozen_string_literal: true

module Types
  # The base type for querying the GraphQL API.
  class QueryType < Types::BaseObject
    description <<~TEXT
    The entry point for retrieving data from within the API.
    TEXT

    include GraphQL::Types::Relay::HasNodeField
    include GraphQL::Types::Relay::HasNodesField

    # @!group Query Implementations

    implements Types::QueriesCollection
    implements Types::QueriesControlledVocabulary
    implements Types::QueriesDiscussion
    implements Types::QueriesDiscussionSummary
    implements Types::QueriesInvitation
    implements Types::QueriesProvider
    implements Types::QueriesProviderEditorAssignment
    implements Types::QueriesSolution
    implements Types::QueriesSolutionDraft
    implements Types::QueriesSolutionImport
    implements Types::QueriesSolutionIntake
    implements Types::QueriesSolutionProperty
    implements Types::QueriesSubmissionReviews
    implements Types::QueriesUser

    # @!endgroup Query Implementations
  end
end
