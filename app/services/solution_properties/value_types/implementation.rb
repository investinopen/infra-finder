# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    class Implementation < Abstract
      top_level! :implementation

      option :implementation, ::Implementation::Type, default: proc { property.implementation }

      option :link_mode, Types::LinkMode, default: proc { implementation.link_mode }

      option :status_property_key, Types::RequiredString, default: proc { property.implementation.enum_property.name }

      delegate :name, to: :implementation, prefix: true

      private

      def attrs_for_reference = super.merge(implementation_name:, link_mode:, status_property_key:)

      def inspect_flags(scope:)
        scope.join_flags([link_mode])
      end
    end
  end
end
