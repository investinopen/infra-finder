# frozen_string_literal: true

# A connection between a {Solution} and a {Collection}.
class CollectionItem < ApplicationRecord
  include TimestampScopes

  belongs_to :collection, inverse_of: :collection_items, counter_cache: :solutions_count, touch: true
  belongs_to :solution, inverse_of: :collection_items

  validates :solution_id, uniqueness: { scope: :collection_id }
end
