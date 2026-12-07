# frozen_string_literal: true

module Types
  # @see SolutionProperties::ValueTypes::StructuredField
  class StructuredFieldValueType < Types::BaseObject
    graphql_name "StructuredField"

    description <<~TEXT
    One field of an entry in a structured list.
    TEXT

    field :name, String, null: false do
      description <<~TEXT
      The field's name on the entry type.
      TEXT
    end

    field :label, String, null: false do
      description <<~TEXT
      A human-readable label.
      TEXT
    end

    field :scalar, ::Types::ScalarKindType, null: false do
      description <<~TEXT
      The kind of value.
      TEXT
    end

    field :required, Boolean, null: false do
      description <<~TEXT
      Whether each entry must have a value.
      TEXT
    end
  end
end
