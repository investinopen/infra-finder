# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    class Implementation < Abstract
      top_level! :implementation

      option :implementation, ::Implementation::Type, default: proc { property.implementation }

      option :link_mode, Types::LinkMode, default: proc { implementation.link_mode }

      option :status_property_key, Types::RequiredString, default: proc { property.implementation.enum_property.name }

      private

      def inspect_flags(scope:)
        scope.join_flags([link_mode])
      end
    end
  end
end
