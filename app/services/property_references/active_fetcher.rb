# frozen_string_literal: true

module PropertyReferences
  # @see PropertyReferences::FetchActive
  class ActiveFetcher < Support::HookBased::Actor
    include Dry::Initializer[undefined: false].define -> do
      param :property, ::SolutionProperty::Type
    end

    standard_execution!

    # @return [Integer]
    attr_reader :position

    # @return [PropertyReference]
    attr_reader :reference

    delegate :name, to: :property

    # @return [Dry::Monads::Success(PropertyReference)]
    def call
      run_callbacks :execute do
        yield prepare!

        yield assign!

        yield persist!
      end

      Success reference
    end

    wrapped_hook! def prepare
      @reference = PropertyReference.find_or_initialize_by(name:)

      @position = SolutionProperty.for_graphql.index(property) + 1

      super
    end

    wrapped_hook! def assign
      @reference.position = position
      @reference.value_type = property.value_type.for_reference

      super
    end

    wrapped_hook! def persist
      @reference.save!

      super
    end
  end
end
