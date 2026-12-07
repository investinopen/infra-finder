# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    class StructuredField < Abstract
      kind! :structured_field

      option :name, Types::RequiredString
      option :label, Types::RequiredString
      option :scalar, Types::ScalarKind
      option :required, Types::Bool, default: proc { false }

      private

      def inspect_identification = identify(:name)

      def inspect_flags(scope:)
        scope.join_flags([scalar])
      end

      def inspect_info(scope:)
        info = []

        info << "required" if required

        scope.join_info(info)
      end
    end
  end
end
