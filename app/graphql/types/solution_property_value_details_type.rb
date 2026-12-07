# frozen_string_literal: true

module Types
  module SolutionPropertyValueDetailsType
    include Types::BaseInterface

    description <<~TEXT
    The details of a solution property's value.
    TEXT

    field :kind, Types::SolutionPropertyValueKindType, null: false do
      description <<~TEXT
      The kind of the solution property's value.
      TEXT
    end
  end
end
