# frozen_string_literal: true

class CreateCollections < ActiveRecord::Migration[8.1]
  def change
    create_table :collections, id: :uuid do |t|
      t.citext :name, null: false
      t.citext :slug, null: false
      t.text :description
      t.bigint :solutions_count, null: false, default: 0
      t.enum :publication, enum_type: :publication, null: false, default: "unpublished"
      t.datetime :published_at
      t.virtual :normalized_name, type: :citext, null: false, as: %[normalize_ransackable(name)], stored: true

      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }

      t.index :normalized_name
      t.index :slug, unique: true
    end

    create_table :collection_items, id: :uuid do |t|
      t.references :collection, null: false, foreign_key: { on_delete: :cascade }, type: :uuid, index: false
      t.references :solution, null: false, foreign_key: { on_delete: :cascade }, type: :uuid

      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }

      t.index %i[collection_id solution_id], unique: true, name: "index_collection_items_uniqueness"
    end
  end
end
