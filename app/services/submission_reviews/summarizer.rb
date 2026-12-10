# frozen_string_literal: true

module SubmissionReviews
  # @see SubmissionReviews::Summarize
  class Summarizer < Support::HookBased::Actor
    include Dry::Initializer[undefined: false].define -> do
      param :kind, Types::SubmittableKind

      option :since, Types::Params::Time.optional, optional: true
    end

    standard_execution!

    # @return [SubmissionReviews::Summary]
    attr_reader :summary

    # @return [Time, nil]
    attr_reader :first_submitted_at

    # @return [Time, nil]
    attr_reader :last_submitted_at

    # @return [Integer]
    attr_reader :in_review_count

    # @return [ActiveSupport::Duration, nil]
    attr_reader :in_review_resolved_duration

    # @return [ActiveSupport::Duration, nil]
    attr_reader :overall_wait_duration

    # @return [ActiveSupport::Duration, nil]
    attr_reader :wait_duration

    def initialize(...)
      super

      set_up_scopes!
    end

    # @return [Dry::Monads::Result]
    def call
      run_callbacks :execute do
        yield aggregate!
      end

      Success @summary
    end

    wrapped_hook! def aggregate
      @first_submitted_at = @review_submissions.minimum(:first_submitted_at)
      @last_submitted_at = @review_submissions.maximum(:submitted_at)

      @in_review_count = @review_submissions.count

      @wait_duration = @review_statuses.average(:wait_duration)
      @in_review_resolved_duration = @resolved_submissions.average(:in_review_duration)
      @overall_wait_duration = @review_statuses.average(:overall_wait_duration)

      @summary = SubmissionReviews::Summary.new(
        kind:,
        since:,
        first_submitted_at:,
        last_submitted_at:,
        in_review_count:,
        in_review_resolved_duration:,
        overall_wait_duration:,
        wait_duration:
      )

      super
    end

    private

    # @return [void]
    def set_up_scopes!
      case kind
      in "draft"
        @submissions = SolutionDraftSubmission.all
        @submission_statuses = SolutionDraftSubmissionStatus.all
      in "intake"
        @submissions = SolutionIntakeSubmission.all
        @submission_statuses = SolutionIntakeSubmissionStatus.all
      end

      @resolved_submissions = @submissions.resolved.since(since)

      @review_submissions = @submissions.in_review
      @review_statuses = @submission_statuses.in_review
    end
  end
end
