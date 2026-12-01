# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::SolutionCreateDraft
    # @see Mutations::Implementations::SolutionCreateDraft
    class SolutionCreateDraft < VOGMutations::Contract
      json do
        required(:solution).value(:solution)
      end

      rule(:solution) do
        base.failure(:drafts_limit_exceeded, count: value.drafts_limit) if value.drafts_limit_met?
      end
    end
  end
end
