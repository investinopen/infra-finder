# frozen_string_literal: true

module Types
  module Diffable
    # @see ::Diffs::Kinds::Boolean
    # @!generator normalized:type
    class BooleanType < ::Types::Diffable::Abstract
      wraps! :boolean

      graphql_name "DiffableBoolean"

      description <<~TEXT
      A typed diff object for Boolean.
      TEXT

      field :old_bool, Boolean, null: false do
        description <<~TEXT
        The old value.
        TEXT
      end

      field :new_bool, Boolean, null: false do
        description <<~TEXT
        The new value.
        TEXT
      end
    end
  end
end
