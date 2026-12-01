# frozen_string_literal: true

module Solutions
  # Create a {SolutionDraft} from a {Solution}.
  class DraftCreator < Support::HookBased::Actor
    include Dry::Initializer[undefined: false].define -> do
      param :solution, Types::Actual

      option :enforce_drafts_limit, Types::Bool, default: proc { true }

      option :drafts_limit, Types::Integer, default: proc { solution.drafts_limit }

      option :user, Types::User.optional, optional: true
    end

    # @return [SolutionDraft]
    attr_reader :draft

    standard_execution!

    include InfraFinder::Deps[
      assign_attributes: "solutions.assign_attributes",
    ]

    # @return [Integer]
    attr_reader :pending_drafts_count

    # @return [Dry::Monads::Success(SolutionDraft)]
    def call
      run_callbacks :execute do
        yield prepare!

        yield assign!
      end

      Success draft
    end

    wrapped_hook! def prepare
      @draft = nil

      @pending_drafts_count = solution.solution_drafts.pending.count

      if enforce_drafts_limit && pending_drafts_count >= drafts_limit
        return Failure[:drafts_limit_exceeded, drafts_limit]
      else
        @draft = solution.solution_drafts.build(user:)
      end

      super
    end

    wrapped_hook! def assign
      yield assign_attributes.(solution, draft)

      super
    end
  end
end
