# frozen_string_literal: true

module PropertyReferences
  module ValueTypes
    class Association < Abstract
      top_level! :association

      attribute :type_name, :string
      attribute :multiple, :boolean, default: false

      private

      def inspect_flags(scope:)
        scope.join_flags([type_name])
      end

      def inspect_info(scope:)
        info = []

        info << "multiple" if multiple

        scope.join_info(info)
      end
    end
  end
end
