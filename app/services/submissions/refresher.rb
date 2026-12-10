# frozen_string_literal: true

module Submissions
  # @see Submissions::Refresh
  class Refresher < Support::HookBased::Actor
    include Dry::Initializer[undefined: false].define -> do
      param :input, Types::RefreshInput
    end

    standard_execution!

    # @return [Integer]
    attr_reader :affected_rows

    # @return ["draft", "intake"]
    attr_reader :kind

    # @return [String]
    attr_reader :query_path

    # @return [Submittable, nil]
    attr_reader :submittable

    def initialize(...)
      super

      process! input

      @query_path = "solution_#{kind}s.refresh_submissions"

      @affected_rows = 0
    end

    # @return [Dry::Monads::Success(Integer)]
    def call
      run_callbacks :execute do
        yield refresh!

        yield maybe_reload_submittable!
      end

      Success affected_rows
    end

    wrapped_hook! def refresh
      result = yield call_operation("queries.run", query_path)

      @affected_rows = result.affected_rows

      super
    end

    wrapped_hook! def maybe_reload_submittable
      return Success() unless submittable

      submittable.reload_submission

      super
    end

    private

    # @param [Submittable, "draft", "intake"]
    # @return [void]
    def process!(value)
      case value
      in Types::SubmittableKind => kind
        @kind = kind.to_s
      in ::Submittable::Type => record
        @submittable = record

        process! record.submittable_kind.to_s
      else
        # simplecov:disable
        raise ArgumentError, "Cannot process input: #{value.inspect}"
        # simplecov:enable
      end
    end
  end
end
