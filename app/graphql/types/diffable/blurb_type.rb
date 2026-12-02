# frozen_string_literal: true

module Types
  module Diffable
    # @see ::Diffs::Kinds::Blurb
    # @!generator normalized:type
    class BlurbType < ::Types::Diffable::Abstract
      wraps! :blurb

      graphql_name "DiffableBlurb"

      description <<~TEXT
      A typed diff object for Blurb.
      TEXT

      field :old_blurb, String do
        description <<~TEXT
        The old value.
        TEXT
      end

      field :new_blurb, String do
        description <<~TEXT
        The new value.
        TEXT
      end
    end
  end
end
