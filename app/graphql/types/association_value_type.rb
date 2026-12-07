# frozen_string_literal: true

module Types
  # @see SolutionProperties::ValueTypes::Association
  class AssociationValueType < Types::BaseObject
    graphql_name "AssociationValue"

    description <<~TEXT
    A reference to another record, such as the solution's provider.
    TEXT

    implements ::Types::SolutionPropertyValueDetailsType

    field :type_name, String, null: false do
      description <<~TEXT
      The GraphQL type of the referenced record, e.g. `Provider`.
      TEXT
    end

    field :multiple, Boolean, null: false do
      description <<~TEXT
      Whether more than one record can be referenced.
      TEXT
    end
  end
end
