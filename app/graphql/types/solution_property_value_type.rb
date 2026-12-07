# frozen_string_literal: true

module Types
  # @see SolutionProperties::ValueType
  class SolutionPropertyValueType < Types::BaseUnion
    graphql_name "SolutionPropertyValue"

    description <<~TEXT
    What a solution property's value is.
    TEXT

    possible_types ::Types::ScalarValueType, ::Types::EnumValueType, ::Types::VocabularyValueType,
      ::Types::AssociationValueType, ::Types::StructuredListValueType, ::Types::ImplementationValueType

    class << self
      # @return [Class]
      def resolve_type(object, _context) = object.class.graphql_node_type
    end
  end
end
