# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    class StructuredList < Abstract
      top_level! :structured_list

      option :store_model_type_name, Types::RequiredString, default: proc { property.store_model_type_name }
      option :model, Types::Class, default: proc { store_model_type_name.constantize }
      option :fields, StructuredField::List, default: proc { derive_fields }
      option :free_input_key, Types::OptionalString, default: proc { property.free_input_name }

      private

      def attrs_for_reference = super.merge(store_model_type_name:, free_input_key:, fields: fields.as_json)

      def derive_fields
        required = model.validators.select { _1.kind == :presence }.flat_map(&:attributes).map(&:to_s)

        urls = model.validators.select { _1.kind == :url }.flat_map(&:attributes).map(&:to_s)

        model.attribute_types.map do |name, type|
          label = model.human_attribute_name(name)
          scalar = urls.include?(name) ? "url" : type.type.to_s

          attrs = {
            label:,
            scalar:,
            required: name.in?(required),
            name: name.camelize(:lower),
          }

          StructuredField.new(**attrs)
        end
      end

      def inspect_flags(scope:)
        flags = [property.store_model_type_name]

        flags << free_input_key if free_input_key.present?

        scope.join_flags(flags)
      end

      def inspect_info(scope:)
        scope.join_info(fields.map(&:name))
      end
    end
  end
end
