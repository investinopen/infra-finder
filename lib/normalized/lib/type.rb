# frozen_string_literal: true

module Normalized
  class Type < Support::FrozenRecordHelpers::AbstractRecord
    include Normalized::WithInflector
    include ObjectInspector::InspectBehaviors
    include Support::Typing

    self.primary_key = :name

    add_index :name, unique: true

    scope :with_stringifier, -> { where(stringifies: true) }

    DIFFABLE_GRAPHQL_NAME_FORMAT = "Diffable%<base_klass_name>s"

    schema!(types: Normalized::TypeRegistry) do
      required(:name).filled(:type_name)
      required(:graphql_type_name).filled(:string)

      required(:base_klass_name).filled(:string)
      # Whether type has a complex comparison logic
      required(:complex_cmp).value(:bool)
      # Whether type has a complex equality logic
      required(:complex_eq).value(:bool)
      required(:diffable).value(:bool)
      required(:diff_method).filled(:string)
      required(:nullable).value(:bool)
      required(:suffix).filled(:string)
      required(:dry_type).value(:dry_type)
      required(:diffable_graphql_name).filled(:string)
      required(:graphql_type_name).filled(:string)
      required(:stringifies).value(:bool)
    end

    calculates! :base_klass_name do |record|
      inflector.camelize_upper(record["name"].to_s)
    end

    calculates! :dry_type do |record|
      Normalized::TypeRegistry.resolve(record["name"])
    end

    calculates_format! :diffable_graphql_name, DIFFABLE_GRAPHQL_NAME_FORMAT

    calculates_format! :diff_method, "%<name>s"

    calculates_format! :suffix, "%<name>s"

    default_attributes!(
      complex_cmp: false,
      complex_eq: false,
      diffable: true,
      nullable: false,
      stringifies: false
    )

    klass_name_pair! :diff_kind do
      "::Diffs::Kinds::#{base_klass_name}"
    end

    klass_name_pair! :diff_gql_type do
      "::Types::Diffable::#{base_klass_name}Type"
    end

    klass_name_pair! :serializer do
      "::Normalized::Serialization::#{base_klass_name}"
    end

    klass_name_pair! :stringifier do
      "::Normalized::Coercion::Strings::#{base_klass_name}" if stringifies?
    end

    klass_name_pair! :value do
      "::Normalized::Value::#{base_klass_name}"
    end

    # @return [Pathname] The path to the GraphQL type file for this diffable type.
    def diff_gql_type_path
      base = diff_gql_type_klass_name.delete_prefix("::").underscore

      base = "#{base}.rb"

      Rails.root.join("app", "graphql", base)
    end

    # @api private
    # @return [String]
    def diff_builder_code
      <<~RUBY
      # @return [#{diff_kind_klass_name}]
      def #{name}(old, new, **) = #{diff_kind_klass_name}.new(old, new, **)
      RUBY
    end

    private

    def inspect_identification = identify(:name)

    def inspect_flags(scope:)
      flags = []
      flags << "diffable" if diffable?

      scope.join_flags(flags)
    end

    class << self
      # @return [String]
      def diff_builder_code = all.map(&:diff_builder_code).join("\n")

      def stringifiers
        with_stringifier
      end
    end
  end
end
