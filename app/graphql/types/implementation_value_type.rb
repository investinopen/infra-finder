# frozen_string_literal: true

module Types
  # @see SolutionProperties::ValueTypes::Implementation
  class ImplementationValueType < Types::BaseObject
    graphql_name "ImplementationValue"

    description <<~TEXT
    How a solution implements a practice: supporting links and a statement. Its status is a separate property.
    TEXT

    implements ::Types::SolutionPropertyValueDetailsType

    field :link_mode, ::Types::ImplementationLinkModeType, null: false do
      description <<~TEXT
      How many links it takes.
      TEXT
    end

    field :status_property_key, String, null: false do
      description <<~TEXT
      The key of the property holding its status.
      TEXT
    end
  end
end
