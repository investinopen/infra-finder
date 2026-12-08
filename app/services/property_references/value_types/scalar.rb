# frozen_string_literal: true

module PropertyReferences
  module ValueTypes
    class Scalar < Abstract
      top_level! :scalar

      attribute :scalar, :string, default: :string

      attribute :max_length, :integer

      private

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
