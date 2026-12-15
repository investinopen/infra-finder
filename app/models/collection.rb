# frozen_string_literal: true

# A named group of {Solution}s, curated by admins and shown on its own public page.
#
# @see CollectionItem
class Collection < ApplicationRecord
  include ObjectInspector::InspectBehaviors
  include SluggedByName
  include TimestampScopes

  has_normalized_name!

  pg_enum! :publication, as: :publication, allow_blank: false, default: :unpublished

  has_many :collection_items, inverse_of: :collection, dependent: :destroy
  has_many :solutions, through: :collection_items

  scope :in_default_order, -> { in_alphabetical_order }

  strip_attributes only: :description

  validates :name, length: { maximum: 200 }

  before_validation :maybe_touch_published_at!, if: :publication_changed?

  # Solutions that are already in the collection are left as they are.
  #
  # @param [<Solution>] new_solutions
  # @return [void]
  def add_solutions!(new_solutions)
    transaction do
      new_solutions.each do |solution|
        collection_items.where(solution:).first_or_create!
      end
    end
  end

  # Solutions that are not in the collection are ignored.
  #
  # @param [<Solution>] old_solutions
  # @return [void]
  def remove_solutions!(old_solutions)
    transaction do
      collection_items.where(solution: old_solutions).destroy_all
    end
  end

  private

  def inspect_identification = identify(:name)

  # @return [void]
  def maybe_touch_published_at!
    self.published_at = published? ? Time.current : nil
  end
end
