# frozen_string_literal: true

module Types
  # @see SolutionProperties::ValueTypes::Enum
  class EnumValueType < Types::BaseObject
    graphql_name "EnumValue"

    description <<~TEXT
    One value from a fixed list of options.
    TEXT

    implements ::Types::SolutionPropertyValueDetailsType

    field :options, [::Types::SolutionPropertyOptionType, { null: false }], null: false do
      description <<~TEXT
      The choices.
      TEXT
    end
  end
end
