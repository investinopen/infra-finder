# frozen_string_literal: true

class TrackSubmissions < ActiveRecord::Migration[8.1]
  KINDS = %w[draft intake].freeze

  def change
    create_enum :submittable_kind, KINDS

    create_table :submissions, id: :uuid do |t|
      t.references :submittable, type: :uuid, null: false, polymorphic: true, index: { unique: true }

      t.references :solution, type: :uuid, null: true, foreign_key: { on_delete: :cascade }

      t.enum :submittable_kind, enum_type: :submittable_kind

      t.boolean :outlier, null: false, default: false
      t.boolean :resolved, null: false, default: false

      t.bigint :revision_cycles_count, null: false, default: 0
      t.bigint :submissions_count, null: false, default: 0

      t.interval :in_review_duration, null: false, default: '0'
      t.interval :approved_duration
      t.interval :rejected_duration
      t.interval :resolved_duration

      t.timestamp :first_submitted_at
      t.timestamp :submitted_at
      t.timestamp :approved_at
      t.timestamp :rejected_at
      t.timestamp :resolved_at
      t.timestamp :last_transition_at

      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }
    end

    KINDS.each do |kind|
      track_submission_for!(kind)
    end
  end

  private

  # @param [Symbol] kind
  # @return [void]
  def track_submission_for!(kind)
    prefix = :"solution_#{kind}"

    base_table = prefix.to_s.tableize.to_sym

    enum_type = :"#{prefix}_state"

    fk = :"#{prefix}_id"

    submission_table = :"#{prefix}_submissions"

    transition_table = :"#{prefix}_transitions"

    create_table submission_table, id: :uuid do |t|
      t.references prefix, type: :uuid, null: false, foreign_key: { on_delete: :cascade }, index: { unique: true }
      t.references :solution, type: :uuid, null: true, foreign_key: { on_delete: :cascade }
      t.references :submittable, type: :uuid, null: false, polymorphic: true, index: { unique: true }

      t.enum :state, enum_type:, null: false, default: "pending"
      t.enum :submittable_kind, enum_type: :submittable_kind, default: kind

      t.boolean :outlier, null: false, default: false
      t.boolean :resolved, null: false, default: false

      t.bigint :revision_cycles_count, null: false, default: 0
      t.bigint :submissions_count, null: false, default: 0

      t.interval :in_review_duration, null: false, default: '0'
      t.interval :approved_duration
      t.interval :rejected_duration
      t.interval :resolved_duration

      t.timestamp :first_submitted_at
      t.timestamp :submitted_at
      t.timestamp :approved_at
      t.timestamp :rejected_at
      t.timestamp :resolved_at
      t.timestamp :last_transition_at

      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }

      t.index [fk, :submitted_at]
    end

    reversible do |dir|
      dir.up do
        exec_update <<~SQL
        ALTER TABLE #{submission_table}
        INHERIT submissions;
        SQL

        populate_submissions_for!(kind)
      end
    end

    create_view :"solution_#{kind}_submission_statuses"
  end

  # @param [Symbol] kind
  # @return [void]
  def populate_submissions_for!(kind)
    query = Rails.root.join("app/queries/solution_#{kind}s/refresh_submissions.sql").read

    exec_update query
  end
end
