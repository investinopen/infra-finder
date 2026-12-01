# frozen_string_literal: true

module Types
  # A selector input object for {Solution} records that
  # allows lookup by either `number` or `slug`.
  #
  # @see QueriesSolution
  class SolutionSelectorInputType < Types::BaseInputObject
    one_of

    description <<~TEXT
    An input object for looking up `<%= model_name %>` records by their unique identifier or slug.
    TEXT

    argument :slug, Types::SlugType, required: false do
      description <<~TEXT
      The encoded slug to look up.
      TEXT
    end

    argument :url_slug, String, required: false do
      description <<~TEXT
      The human-readable slug to look up, as used in public URLs. Previous slugs also match.
      TEXT
    end

    # @return [Solution, nil]
    def prepare
      return load_record_by_url_slug(::Solution, url_slug) if url_slug.present?

      load_record_with(::Solution, slug)
    end
  end
end
