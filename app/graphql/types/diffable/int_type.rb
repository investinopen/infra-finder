# frozen_string_literal: true

module Types
  module Diffable
    # @see ::Diffs::Kinds::Int
    # @!generator normalized:type
    class IntType < ::Types::Diffable::Abstract
      wraps! :int

      graphql_name "DiffableInt"

      description <<~TEXT
      A typed diff object for Int.
      TEXT

      field :old_int, Int do
        description <<~TEXT
        The old value.
        TEXT
      end

      field :new_int, Int do
        description <<~TEXT
        The new value.
        TEXT
      end
    end
  end
end
