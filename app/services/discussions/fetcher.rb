# frozen_string_literal: true

module Discussions
  # @see Discussions::Fetch
  class Fetcher < Support::HookBased::Actor
    include Dry::Initializer[undefined: false].define -> do
      option :commentable, ::Commentable::Type

      option :property_reference, Discussions::Types::PropertyReference.optional, optional: true
    end

    standard_execution!

    delegate :id, to: :commentable, prefix: true
    delegate :id, to: :property_reference, prefix: true, allow_nil: true

    # @return [String]
    attr_reader :commentable_type

    # @return [Discussion]
    attr_reader :discussion

    # @return [:general, :property]
    attr_reader :scope

    # @return [Hash]
    attr_reader :conditions

    # @return [Dry::Monads::Success(Discussion)]
    def call
      run_callbacks :execute do
        yield prepare!

        yield fetch!
      end

      Success discussion
    end

    wrapped_hook! def prepare
      @commentable_type = commentable.model_name.to_s
      @scope = property_reference.present? ? :property : :general

      @conditions = {
        commentable_type:,
        commentable_id:,
        property_reference_id:,
        scope:,
      }

      super
    end

    wrapped_hook! def fetch
      @discussion = Discussion.where(conditions).first_or_create!

      super
    end
  end
end
