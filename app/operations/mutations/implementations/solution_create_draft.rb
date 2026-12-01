# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::SolutionCreateDraft
    class SolutionCreateDraft < VOGMutations::Implementation
      use_contract! :solution_create_draft

      authorizes! :solution, with: :create_draft?

      # @param [Solution] solution
      # @return [void]
      def call(solution:)
        with_attached_result! :solution_draft, solution.create_draft(user: current_user)
      end
    end
  end
end
