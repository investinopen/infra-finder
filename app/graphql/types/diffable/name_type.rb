# frozen_string_literal: true

module Types
  module Diffable
    # @see ::Diffs::Kinds::Name
    # @!generator normalized:type
    class NameType < ::Types::Diffable::Abstract
      wraps! :name

      graphql_name "DiffableName"

      description <<~TEXT
      A typed diff object for Name.
      TEXT

      field :old_name, String, null: false do
        description <<~TEXT
        The old value.
        TEXT
      end

      field :new_name, String, null: false do
        description <<~TEXT
        The new value.
        TEXT
      end
    end
  end
end
