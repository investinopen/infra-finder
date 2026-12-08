# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    class Enum < Abstract
      top_level! :enum

      option :options, Types::Array.of(Types::Hash), default: proc { derive_options }

      private

      def attrs_for_reference = super.merge(options:)

      def derive_options
        ::SolutionProperties::GraphQLOptions.new(property).()
      end
    end
  end
end
