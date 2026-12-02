# frozen_string_literal: true

module Diffs
  module Kinds
    # @abstract
    class Abstract
      extend Dry::Core::ClassAttributes
      extend Dry::Initializer

      include Normalized::WrapsType
      include ObjectInspector::InspectBehaviors
      include Support::Typing

      CHANGED_FLAGS = %w[changed].freeze

      GRAPHQL_NAME_FORMAT = "Diffable%<name>s"

      defines :graphql_name, type: Types::String
      defines :nullable, type: Types::Bool
      defines :new_field, :old_field, type: Types::FieldName

      graphql_name "Diffable__Unknown"

      new_field :_unset
      old_field :_unset

      nullable false

      param :old, Types::Any
      param :new, Types::Any

      option :name, Types::Coercible::String.optional, optional: true

      option :exposed_name, Types::Coercible::String.optional, default: proc { name&.camelize(:lower) }

      # @return [Boolean]
      attr_reader :changed

      alias changed? changed

      # @return [Object]
      attr_reader :value

      def initialize(...)
        super

        @changed = old != new
        @value = changed? ? new : old
      end

      def nullable = self.class.nullable

      alias nullable? nullable

      private

      def inspect_identification
        if changed?
          identify(:old, :new)
        else
          identify(:value)
        end
      end

      def inspect_flags(scope:)
        scope.join_flags(CHANGED_FLAGS) if changed?
      end

      def inspect_name = name.presence&.inspect

      class << self
        # @abstract
        # @param [Object] left
        # @param [Object] right
        def diff?(left, right) = left != right

        private

        def after_type_configuration!
          param :old, dry_type
          param :new, dry_type

          configure_type_suffix! normalized_type.suffix

          graphql_name!
        end

        def graphql_name!(input: name.demodulize)
          value = GRAPHQL_NAME_FORMAT % { name: input }

          graphql_name value
        end

        # @param [Symbol] suffix
        # @return [void]
        def configure_type_suffix!(suffix)
          new_field :"new_#{suffix}"
          old_field :"old_#{suffix}"

          alias_method old_field, :old
          alias_method new_field, :new
        end
      end
    end
  end
end
