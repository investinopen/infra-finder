# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    class Scalar < Abstract
      top_level! :scalar

      option :scalar, Types::ScalarKind, default: proc { property.scalar_kind }

      option :max_length, Types::Integer.optional, default: proc { property.max_length }

      private

      def attrs_for_reference = super.merge(scalar:, max_length:)

      def inspect_flags(scope:)
        scope.join_flags([scalar])
      end

      def inspect_info(scope:)
        info = []

        info << "max_length:#{max_length}" if max_length

        scope.join_info(info)
      end
    end
  end
end
