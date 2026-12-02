# frozen_string_literal: true

module Normalized
  module Coercion
    class Money
      module Types
        include Dry.Types

        HashInput = Hash.schema(
          cents: Integer,
          currency_iso?: String,
        )

        ToMoney = Interface(:to_money)
      end

      # @param [(Integer, String), Integer, ::Money, #to_money, nil] input
      # @return [::Money]
      def call(input)
        case input
        in [Integer => cents, String => currency_iso]
          ::Money.new(cents, currency_iso)
        in Integer => cents
          ::Money.new(cents, ::Money.default_currency)
        in ::Money => money
          money
        in Types::HashInput => hash
          ::Money.new(hash[:cents], hash[:currency_iso])
        in Types::ToMoney
          input.to_money
        else
          ::Money.new 0, ::Money.default_currency
        end
      end
    end
  end
end
