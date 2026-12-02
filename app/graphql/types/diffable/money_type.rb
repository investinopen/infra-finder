# frozen_string_literal: true

module Types
  module Diffable
    # @see ::Diffs::Kinds::Money
    # @!generator normalized:type
    class MoneyType < ::Types::Diffable::Abstract
      wraps! :money

      graphql_name "DiffableMoney"

      description <<~TEXT
      A typed diff object for Money.
      TEXT

      field :old_money, ::Types::MoneyType, null: false do
        description <<~TEXT
        The old value.
        TEXT
      end

      field :new_money, ::Types::MoneyType, null: false do
        description <<~TEXT
        The new value.
        TEXT
      end
    end
  end
end
