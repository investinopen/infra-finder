# frozen_string_literal: true

module PropertyReferences
  module ValueTypes
    class Implementation < Abstract
      top_level! :implementation

      attribute :implementation_name, :string

      attribute :link_mode, :string, default: "none"

      attribute :status_property_key, :string

      def implementation
        @implementation ||= ::Implementation.find(implementation_name)
      end

      private

      def inspect_flags(scope:)
        scope.join_flags([link_mode])
      end
    end
  end
end
