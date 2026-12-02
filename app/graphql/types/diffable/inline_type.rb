# frozen_string_literal: true

module Types
  module Diffable
    # @see ::Diffs::Kinds::Inline
    # @!generator normalized:type
    class InlineType < ::Types::Diffable::Abstract
      wraps! :inline

      graphql_name "DiffableInline"

      description <<~TEXT
      A typed diff object for Inline.
      TEXT

      field :old_inline, String do
        description <<~TEXT
        The old value.
        TEXT
      end

      field :new_inline, String do
        description <<~TEXT
        The new value.
        TEXT
      end
    end
  end
end
