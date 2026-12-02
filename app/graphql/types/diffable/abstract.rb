# frozen_string_literal: true

module Types
  module Diffable
    # @abstract
    class Abstract < Types::BaseObject
      extend Dry::Core::ClassAttributes

      include Normalized::WrapsType

      defines :implementation_klass, type: ::Support::Types::Class
      defines :nullable, type: ::Support::Types::Bool

      nullable false

      implementation_klass ::Diffs::Kinds::Abstract

      implements Types::DiffableType

      # @return [Boolean]
      def nullable = self.class.nullable

      class << self
        # @return [void]
        def after_type_configuration!
          super

          nullable normalized_type.nullable
        end
      end
    end
  end
end
