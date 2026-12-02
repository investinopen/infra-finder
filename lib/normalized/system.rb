# frozen_string_literal: true

module Normalized
  class System < Dry::System::Container
    use :zeitwerk, eager_load: true

    configure do |config|
      config.root = Pathname(__dir__)

      config.inflector = Dry::Inflector.new do |inflections|
        inflections.acronym("API")
        inflections.acronym("DSL")
        inflections.acronym("GQL")
        inflections.acronym("GraphQL")
        inflections.acronym("HTML")
        inflections.acronym("HTTP")
        inflections.acronym("JSON")
        inflections.acronym("SQL")
        inflections.acronym("URL")
      end

      config.component_dirs.auto_register = true

      %w[core lib gql].each do |key|
        config.component_dirs.add key do |dir|
          dir.auto_register = false
          dir.memoize = false

          dir.namespaces.add_root key: nil, const: "normalized"
        end
      end

      config.component_dirs.add "value" do |dir|
        dir.auto_register = false
        dir.memoize = false

        dir.namespaces.add_root key: nil, const: "normalized/value"
      end

      config.component_dirs.add "diffs" do |dir|
        dir.auto_register = true
        dir.memoize = true

        dir.namespaces.add_root key: nil, const: "diffs"
      end

      %w[coercion serialization].each do |key|
        config.component_dirs.add key do |dir|
          dir.auto_register = true
          dir.memoize = true

          dir.namespaces.add_root key:, const: "normalized/#{key}"
        end
      end
    end

    class << self
      # @return [Dry::Inflector]
      def inflector = config.inflector
    end
  end

  Deps = Dry::AutoInject(System)
end
