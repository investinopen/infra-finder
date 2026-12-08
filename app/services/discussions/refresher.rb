# frozen_string_literal: true

module Discussions
  # @see Discussions::Refresh
  class Refresher < Support::HookBased::Actor
    include Dry::Initializer[undefined: false].define -> do
      param :discussion, Types::Discussion

      option :comment, Types::Comment.optional, optional: true

      option :reopen, Types::Bool, default: proc { comment&.persisted? }
    end

    standard_execution!

    # @return [Integer]
    attr_reader :comments_count

    # @return [Time, nil]
    attr_reader :last_commented_at

    # @return [Dry::Monads::Success(Discussion)]
    def call
      run_callbacks :execute do
        yield prepare!

        yield persist!

        yield maybe_reopen!

        yield summarize!
      end

      Success discussion
    end

    wrapped_hook! def prepare
      @comments_count = discussion.comments.count
      @last_commented_at = discussion.comments.maximum(:created_at)

      super
    end

    wrapped_hook! def persist
      discussion.update_columns(comments_count:, last_commented_at:)

      super
    end

    wrapped_hook! def maybe_reopen
      yield discussion.reopen if reopen

      super
    end

    wrapped_hook! def summarize
      yield discussion.summarize

      super
    end
  end
end
