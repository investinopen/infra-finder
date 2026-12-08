# frozen_string_literal: true

module PropertyReferences
  module ValueTypes
    class Enum < Abstract
      top_level! :enum

      attribute :options, ::PropertyReferences::ValueTypes::PropertyOption.to_array_type, default: proc { Dry::Core::Constants::EMPTY_ARRAY }

      private

      def inspect_info(scope:)
        info = []

        info << "options: #{options.size}"

        scope.join_info(info)
      end
    end
  end
end
