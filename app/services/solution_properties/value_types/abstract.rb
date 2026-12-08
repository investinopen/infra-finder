# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    # @abstract
    class Abstract
      extend Dry::Core::ClassAttributes
      extend Dry::Initializer

      include ObjectInspector::InspectBehaviors

      include Support::GQL::ExposesType
      include Support::Typing

      defines :kind, type: Types::ValueKind.optional
      defines :top_level, type: Types::Bool

      top_level false

      # @return [::Types::SolutionPropertyValueKindType]
      def kind = self.class.kind

      class << self
        # @param [Symbol] value
        # @return [void]
        def top_level!(value)
          include TopLevel

          kind! value
        end

        def kind!(value)
          kind value.to_s

          type_name = "::Types::#{kind.camelize(:upper)}ValueType"

          expose_graphql! type_name.constantize
        end
      end

      module TopLevel
        extend ActiveSupport::Concern

        REFERENCE_TYPE = ::PropertyReferences::ValueType.to_type

        included do
          top_level true

          param :property, ::SolutionProperty::Type

          delegate :name, to: :property, prefix: true
        end

        # @return [::PropertyReferences::ValueTypes::Abstract]
        def for_reference = REFERENCE_TYPE.cast(attrs_for_reference)

        private

        # @abstract
        def attrs_for_reference = { kind:, property_name:, }

        def inspect_identification = identify(:property_name)
      end
    end
  end
end
