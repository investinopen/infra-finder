# frozen_string_literal: true

module Queries
  # @abstract
  class Container
    extend Dry::Core::ClassAttributes

    include Dry::Core::Container::Mixin

    DEFAULT_QUERY_ROOT = Rails.root.join("app/queries")

    defines :query_root, type: Support::GlobalTypes::Path

    query_root DEFAULT_QUERY_ROOT

    ROOT_PATH = ?.

    def initialize(...)
      super

      query_root.glob("**/*.sql").each do |path|
        add_query! path
      end
    end

    # @return [Pathname]
    def query_root = self.class.query_root

    private

    # @param [Pathname] path
    # @return [void]
    def add_query!(path)
      relative = path.relative_path_from(query_root)

      namespace = namespace_from(relative)

      name = relative.basename(".sql").to_s

      query = Queries::Query.new(path.read, name:, namespace:)

      register query.key, query
    rescue StandardError => e
      # simplecov:disable
      raise "Failed to load query from #{relative}: #{e.message}"
      # simplecov:enable
    end

    def namespace_from(path)
      dirname = path.dirname.to_s

      return if dirname == ROOT_PATH

      dirname.tr(?/, ?.)
    end
  end
end
