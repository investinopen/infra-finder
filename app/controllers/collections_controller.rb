# frozen_string_literal: true

# @see Collection
class CollectionsController < ApplicationController
  uncacheable! :show

  def show
    @collection = Collection.published.friendly.find params.expect(:id)

    @solutions = @collection.solutions.publicly_accessible_for(current_user).in_default_order.with_all_facets_loaded

    collection_name = @collection.name

    page_meta.site_title = t(".site_title", collection_name:)

    set_current_open_graph!(image: "og/search.png", collection_name:)

    open_graph.url = collection_url(@collection)
  end
end
