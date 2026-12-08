# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    class Association < Abstract
      top_level! :association

      option :type_name, Types::AssociationTypeName, default: proc { property.association_name.to_s.classify }

      option :multiple, Types::Bool, default: proc { false }

      private

      def attrs_for_reference = super.merge(type_name:, multiple:)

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
