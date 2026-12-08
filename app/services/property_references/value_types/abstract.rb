# frozen_string_literal: true

module PropertyReferences
  module ValueTypes
    # @abstract
    class Abstract
      extend Dry::Core::ClassAttributes

      include ObjectInspector::InspectBehaviors

      include Support::EnhancedStoreModel
      include Support::GQL::ExposesType

      defines :kind, type: Types::ValueKind.optional
      defines :top_level, type: Types::Bool

      top_level false

      class << self
        # @param [Symbol] value
        # @return [void]
        def top_level!(value)
          include TopLevel

          kind! value
        end

        def kind!(value)
          kind value.to_s

          type_name = "::Types::#{kind.camelize(:upper)}ValueType"

          expose_graphql! type_name.constantize
        end
      end

      module TopLevel
        extend ActiveSupport::Concern

        included do
          top_level true

          attribute :kind, :string, default: :default_kind

          attribute :property_name, :string
        end

        private

        def default_kind = self.class.kind

        def inspect_identification = identify(:property_name)
      end
    end
  end
end
