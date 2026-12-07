# frozen_string_literal: true

module Types
  # Queries for the metadata describing solution properties.
  module QueriesSolutionProperty
    include Types::BaseInterface

    description <<~TEXT
    Queries for the metadata describing solution properties.
    TEXT

    field :solution_properties, [::Types::SolutionPropertyType, { null: false }], null: false do
      description <<~TEXT
      Every solution property that holds a value, in property order.
      TEXT
    end

    field :solution_property_tabs, [::Types::SolutionPropertyTabType, { null: false }], null: false do
      description <<~TEXT
      The solution form's tabs, in order.
      TEXT
    end

    # @see SolutionProperty.for_graphql
    # @return [<SolutionProperty>]
    def solution_properties = SolutionProperty.for_graphql

    # @see AdminTab.for_graphql
    # @return [<AdminTab>]
    def solution_property_tabs = AdminTab.for_graphql
  end
end
