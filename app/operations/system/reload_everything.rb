# frozen_string_literal: true

module System
  # An operation that is called on every release,
  # as well as before every test run.
  #
  # @api private
  class ReloadEverything
    include Dry::Monads[:do, :result]

    include InfraFinder::Deps[
      check_all_property_references: "property_references.check_all"
    ]

    # @return [Dry::Monads::Result]
    def call
      yield check_all_property_references.()

      Success()
    end
  end
end
