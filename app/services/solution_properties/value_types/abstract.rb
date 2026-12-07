# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    # @abstract
    class Abstract
      extend Dry::Core::ClassAttributes
      extend Dry::Initializer

      include ObjectInspector::InspectBehaviors

      include Support::Typing

      defines :graphql_node_type_name, type: Types::String.optional
      defines :graphql_node_type, type: Types::Class.optional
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

          graphql_node_type_name "::Types::#{kind.camelize(:upper)}ValueType"

          graphql_node_type graphql_node_type_name.constantize
        end
      end

      module TopLevel
        extend ActiveSupport::Concern

        included do
          top_level true

          param :property, ::SolutionProperty::Type

          delegate :name, to: :property, prefix: true
        end

        private

        def inspect_identification = identify(:property_name)
      end
    end
  end
end
