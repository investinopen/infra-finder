# frozen_string_literal: true

module Types
  # @see SolutionProperties::ValueTypes::Scalar
  class ScalarValueType < Types::BaseObject
    graphql_name "ScalarValue"

    description <<~TEXT
    A single value.
    TEXT

    implements ::Types::SolutionPropertyValueDetailsType

    field :scalar, ::Types::ScalarKindType, null: false do
      description <<~TEXT
      The kind of value.
      TEXT
    end

    field :max_length, Integer, null: true do
      description <<~TEXT
      The maximum length of a text value, if any.
      TEXT
    end
  end
end
