# frozen_string_literal: true

module Types
  # An interface for querying {Discussion}.
  module QueriesDiscussion
    include Types::BaseInterface

    description <<~TEXT
    An interface for querying `Discussion` records.
    TEXT

    field :discussion, ::Types::DiscussionType, null: true do
      description <<~TEXT
      Retrieve a single `Discussion` by slug.
      TEXT

      argument :slug, Types::SlugType, required: true do
        description <<~TEXT
        The slug to look up.
        TEXT
      end
    end

    field :discussions, resolver: ::Resolvers::DiscussionResolver

    # @param [String] slug
    # @return [Discussion, nil]
    def discussion(slug:)
      load_record_with(Discussion, slug)
    end
  end
end
