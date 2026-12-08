# frozen_string_literal: true

module Discussions
  # Populate and update {DiscussionSummary} records.
  #
  # @see Discussions::Summarize
  class Summarizer < Support::HookBased::Actor
    standard_execution!

    # @return [Integer]
    attr_reader :affected_rows_count

    # @return [Dry::Monads::Success(Integer)]
    def call
      run_callbacks :execute do
        yield summarize!
      end

      Success affected_rows_count
    end

    wrapped_hook! def summarize
      result = yield call_operation("queries.run", "discussions.summarize")

      @affected_rows_count = result.affected_rows

      super
    end
  end
end
