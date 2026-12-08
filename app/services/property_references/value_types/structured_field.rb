# frozen_string_literal: true

module PropertyReferences
  module ValueTypes
    class StructuredField < Abstract
      kind! :structured_field

      attribute :name, :string
      attribute :label, :string
      attribute :scalar, :string
      attribute :required, :boolean, default: false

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
