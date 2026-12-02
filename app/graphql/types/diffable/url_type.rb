# frozen_string_literal: true

module Types
  module Diffable
    # @see ::Diffs::Kinds::URL
    # @!generator normalized:type
    class URLType < ::Types::Diffable::Abstract
      wraps! :url

      graphql_name "DiffableURL"

      description <<~TEXT
      A typed diff object for URL.
      TEXT

      field :old_url, String do
        description <<~TEXT
        The old value.
        TEXT
      end

      field :new_url, String do
        description <<~TEXT
        The new value.
        TEXT
      end
    end
  end
end
