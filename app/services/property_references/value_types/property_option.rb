# frozen_string_literal: true

module PropertyReferences
  module ValueTypes
    # @see ::Types::SolutionPropertyOptionType
    class PropertyOption
      include Support::EnhancedStoreModel
      include Support::GQL::ExposesType

      expose_graphql! ::Types::SolutionPropertyOptionType

      attribute :label, :string

      attribute :value, :string
    end
  end
end
