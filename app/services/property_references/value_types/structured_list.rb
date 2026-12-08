# frozen_string_literal: true

module PropertyReferences
  module ValueTypes
    class StructuredList < Abstract
      top_level! :structured_list

      attribute :store_model_type_name, :string
      attribute :fields, StructuredField.to_array_type, default: proc { Dry::Core::Constants::EMPTY_ARRAY }
      attribute :free_input_key, :string

      private

      def inspect_flags(scope:)
        flags = [store_model_type_name]

        flags << free_input_key if free_input_key?

        scope.join_flags(flags)
      end

      def inspect_info(scope:)
        scope.join_info(fields.map(&:name))
      end
    end
  end
end
