# frozen_string_literal: true

module Discussions
  # @see Discussions::Resolve
  class Resolver < Support::HookBased::Actor
    include Dry::Initializer[undefined: false].define -> do
      param :discussion, Types::Discussion

      option :comment, Types::Comment.optional, optional: true
    end

    standard_execution!

    # @return [Dry::Monads::Success(Discussion)]
    def call
      run_callbacks :execute do
        yield maybe_transition!
      end

      Success discussion
    end

    wrapped_hook! def maybe_transition
      if discussion.can_transition_to?(:resolved)
        discussion.transition_to!(:resolved)
      end

      super
    end
  end
end
