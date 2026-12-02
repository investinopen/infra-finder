# frozen_string_literal: true

require_relative "../deps"

module Normalized
  class TypeGenerator < Rails::Generators::NamedBase
    include Normalized::Generators::WithDiffKind

    source_root File.expand_path("templates", __dir__)

    def maybe_create_serialization!
      maybe_generate! normalized_type.serializer_klass_name, "serialization.rb.tt", "lib/normalized/serialization/#{normalized_type.name}.rb"
    end

    # @return [void]
    def maybe_create_value!
      maybe_generate! normalized_type.value_klass_name, "value.rb.tt", "lib/normalized/value/#{normalized_type.name}.rb"
    end

    # @return [void]
    def maybe_create_diff_kind!
      maybe_generate! normalized_type.diff_kind_klass_name, "diff_kind.rb.tt", "lib/normalized/diffs/kinds/#{normalized_type.name}.rb"
    end

    # @return [void]
    def create_diffable_type!
      template "diffable_type.rb.tt", normalized_type.diff_gql_type_path
    end

    private

    # @return [String]
    def diff_gql_field_args(adjective)
      [].tap do |args|
        args << diff_kind.__send__("#{adjective}_field").inspect
        args << normalized_type.graphql_type_name
        args << "null: false" unless nullable?
      end.join(", ")
    end
  end
end
