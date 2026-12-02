# frozen_string_literal: true

module Types
  module Diffable
    # @see ::Diffs::Kinds::Email
    # @!generator normalized:type
    class EmailType < ::Types::Diffable::Abstract
      wraps! :email

      graphql_name "DiffableEmail"

      description <<~TEXT
      A typed diff object for Email.
      TEXT

      field :old_email, String do
        description <<~TEXT
        The old value.
        TEXT
      end

      field :new_email, String do
        description <<~TEXT
        The new value.
        TEXT
      end
    end
  end
end
