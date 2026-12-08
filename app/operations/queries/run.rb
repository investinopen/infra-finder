# frozen_string_literal: true

module Queries
  class Run
    include Dry::Monads[:result]
    include InfraFinder::Deps[
      map: "queries.map"
    ]

    # @param [String] name the name of a query to run
    # @param [Hash] params the parameters to pass to the query
    # @return [Dry::Monads::Success(ActiveRecord::Result)]
    def call(name, **params)
      query = map[name]

      result = query.(**params)

      Success result
    end
  end
end
