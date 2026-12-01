# frozen_string_literal: true

module Types
  # An interface for querying {SolutionDraft}.
  module QueriesSolutionDraft
    include Types::BaseInterface

    description <<~TEXT
    An interface for querying `SolutionDraft` records.
    TEXT

    field :solution_draft, ::Types::SolutionDraftType, null: true do
      description <<~TEXT
      Fetch a single solution draft record.
      TEXT

      argument :with, ::Types::SolutionDraftSelectorInputType, required: true do
        description <<~TEXT
        The criteria to fetch the draft with.
        TEXT
      end
    end

    field :solution_drafts, resolver: ::Resolvers::SolutionDraftResolver do
      description <<~TEXT
      Look up solution drafts globally.
      TEXT
    end

    # @return [SolutionDraft, nil]
    def solution_draft(with:) = with
  end
end
