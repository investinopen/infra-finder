# frozen_string_literal: true

module Normalized
  module WrapsType
    extend ActiveSupport::Concern

    included do
      extend Dry::Core::ClassAttributes

      defines :dry_type, type: ::Support::Types::DryType
      defines :normalized_type, type: ::Normalized::Type::Type.optional

      dry_type Types::Any

      normalized_type nil
    end

    delegate :nullable?, to: :normalized_type

    # @return [Dry::Types::Type]
    def dry_type = self.class.dry_type

    # @return [::Normalized::Type]
    def normalized_type = self.class.normalized_type

    module ClassMethods
      # @param [Symbol] type_name The name of the normalized type to wrap
      # @return [void]
      def wraps!(type_name)
        type = Normalized::Type.find(type_name)

        normalized_type type

        dry_type normalized_type.dry_type

        after_type_configuration!
      end

      # @abstract
      # @api private
      # @return [void]
      def after_type_configuration!; end
    end
  end
end
