# frozen_string_literal: true

module Queries
  class Query
    include Dry::Core::Equalizer.new(:key)
    include Dry::Initializer[undefined: false].define -> do
      param :raw_source, Types::Source

      option :name, Types::Name

      option :namespace, Types::Namespace, optional: true
    end

    # @return [String]
    attr_reader :key

    def initialize(...)
      super

      @key = [namespace, name].compact.join(?.)
    end

    # @param [Hash] binds
    # @return [ActiveRecord::Result]
    def call(**binds)
      query = bind_query(**binds)

      exec_query(query)
    end

    private

    def bind_query(**binds)
      ApplicationRecord.sanitize_sql([raw_source, binds])
    end

    def exec_query(bound_query)
      ApplicationRecord.connection.exec_query(bound_query)
    end
  end
end
