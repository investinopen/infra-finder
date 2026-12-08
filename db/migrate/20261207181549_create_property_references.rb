# frozen_string_literal: true

class CreatePropertyReferences < ActiveRecord::Migration[8.1]
  def change
    create_enum :property_reference_status, %w[active orphaned unknown]
    create_enum :property_reference_kind, %w[unknown]

    create_table :property_references, id: :uuid do |t|
      t.enum :kind, enum_type: :property_reference_kind, null: false, default: "unknown"

      t.enum :status, enum_type: :property_reference_status, null: false, default: "unknown"

      t.bigint :comments_count, null: false, default: 0

      t.bigint :discussions_count, null: false, default: 0

      t.bigint :position, null: true

      t.citext :name, null: false

      t.jsonb :details, null: false, default: {}

      t.jsonb :value_type, null: false, default: {}

      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }

      t.index :name, unique: true
    end
  end
end
