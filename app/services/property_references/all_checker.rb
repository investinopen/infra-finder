# frozen_string_literal: true

module PropertyReferences
  # @see PropertyReferences::CheckAll
  class AllChecker < Support::HookBased::Actor
    standard_execution!

    # @return [<String>]
    attr_reader :active_names

    # @return [Dry::Monads::Success(void)]
    def call
      run_callbacks :execute do
        yield prepare!

        yield populate!

        yield mark_orphans!
      end

      Success()
    end

    wrapped_hook! def prepare
      @active_names = []

      super
    end

    wrapped_hook! def populate
      SolutionProperty.for_graphql.each do |property|
        reference = yield property.fetch_active_reference

        @active_names << reference.name
      end

      super
    end

    wrapped_hook! def mark_orphans
      PropertyReference.not_orphaned.where.not(name: @active_names).each do |orphan|
        orphan.save!
      end

      super
    end
  end
end
