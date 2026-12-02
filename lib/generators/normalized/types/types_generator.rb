# frozen_string_literal: true

require_relative "../deps"

module Normalized
  class TypesGenerator < Rails::Generators::Base
    source_root File.expand_path("templates", __dir__)

    # @return [void]
    def generate_all_types!
      Normalized::Type.each do |type|
        Rails::Generators.invoke "normalized:type", [type.name.to_s]
      end
    end

    # @return [void]
    def generate_diffs!
      template "diffs.rb.tt", "lib/normalized/diffs/coercion.rb"
    end
  end
end
