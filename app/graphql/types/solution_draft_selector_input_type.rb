# frozen_string_literal: true

module Types
  # A selector input object for {SolutionDraft} records that
  # allows lookup by either `number` or `slug`.
  #
  # @see QueriesSolutionDraft
  class SolutionDraftSelectorInputType < Types::BaseInputObject
    one_of

    description <<~TEXT
    An input object for looking up `<%= model_name %>` records by their unique identifier or slug.
    TEXT

    argument :number, ::Types::SolutionDraftNumberSelectorInputType, required: false do
      description "The unique identifier for the `SolutionDraft`."
    end

    argument :slug, Types::SlugType, required: false do
      description "The slug for the `SolutionDraft`."
    end

    # @return [SolutionDraft, nil]
    def prepare
      return number if number.present?

      load_record_with(::SolutionDraft, slug)
    end
  end
end
