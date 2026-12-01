# frozen_string_literal: true

module Types
  class SolutionDraftNumberSelectorInputType < Types::BaseInputObject
    description <<~TEXT
    An input type allowing a polymorphic lookup for
    a solution draft by solution & draftNumber.
    TEXT

    argument :solution, Types::SolutionSelectorInputType, required: true do
      description <<~TEXT
      A solution to query by.
      TEXT
    end

    argument :draft_number, Integer, required: true do
      description <<~TEXT
      The number of the solution to fetch.
      TEXT
    end

    # @return [SolutionDraft, nil]
    def prepare
      solution_id = solution.try(:id)

      args = [solution_id, draft_number]

      load_record_with(::SolutionDraft, args, find_by: %i[solution_id draft_number])
    end
  end
end
