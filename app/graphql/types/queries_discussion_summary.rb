# frozen_string_literal: true

module Types
  # An interface for querying {DiscussionSummary}.
  module QueriesDiscussionSummary
    include Types::BaseInterface

    description <<~TEXT
    An interface for querying `DiscussionSummary` records.
    TEXT

    field :discussion_summary, ::Types::DiscussionSummaryType, null: true do
      description <<~TEXT
      Retrieve a single `DiscussionSummary` by slug.
      TEXT

      argument :slug, Types::SlugType, required: true do
        description <<~TEXT
        The slug to look up.
        TEXT
      end
    end

    field :discussion_summaries, resolver: ::Resolvers::DiscussionSummaryResolver

    # @param [String] slug
    # @return [DiscussionSummary, nil]
    def discussion_summary(slug:)
      load_record_with(DiscussionSummary, slug)
    end
  end
end
