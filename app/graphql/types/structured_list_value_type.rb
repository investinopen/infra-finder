# frozen_string_literal: true

module Types
  # @see SolutionProperties::ValueTypes::StructuredList
  class StructuredListValueType < Types::BaseObject
    graphql_name "StructuredListValue"

    description <<~TEXT
    A list of structured entries, such as grants or institutions.
    TEXT

    implements ::Types::SolutionPropertyValueDetailsType

    field :fields, [::Types::StructuredFieldValueType, { null: false }], null: false do
      description <<~TEXT
      The fields of each entry.
      TEXT
    end

    field :free_input_key, String, null: true do
      description <<~TEXT
      The free-text property for information that does not fit the entries.
      TEXT
    end
  end
end
