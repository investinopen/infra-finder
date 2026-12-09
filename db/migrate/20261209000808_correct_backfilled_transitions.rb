# frozen_string_literal: true

class CorrectBackfilledTransitions < ActiveRecord::Migration[8.1]
  def change
    correct_transitions! :invitation, default_state: :pending
    correct_transitions! :solution_draft, default_state: :pending
    correct_transitions! :solution_import, default_state: :pending
    correct_transitions! :solution_intake, default_state: :pending
    correct_transitions! :subscription, default_state: :unsubscribed
    correct_transitions! :user, default_state: :pending
  end

  private

  def correct_transitions!(prefix, default_state:, **options)
    config = MigrationConfig.new(prefix, default_state:, **options)

    change_table config.transitions_table do |t|
      t.interval :from_duration
    end

    reversible do |dir|
      dir.up do
        backfill_initial_transitions_for!(prefix, config)
        backfill_from_state_for!(prefix, config)
        backfill_from_duration_for!(prefix, config)
      end
    end
  end

  def backfill_initial_transitions_for!(prefix, config)
    exec_update <<~SQL
    WITH existing_initial_transitions AS (
      SELECT DISTINCT ON (#{config.foreign_key})
        #{config.foreign_key},
        to_state
      FROM #{config.transitions_table}
      WHERE
        to_state = #{connection.quote(config.default_state)}
        AND
        sort_key <= 10
      ORDER BY #{config.foreign_key}, sort_key ASC
    ), oldest_transition AS (
      SELECT DISTINCT ON (#{config.foreign_key})
        #{config.foreign_key},
        to_state,
        sort_key
      FROM #{config.transitions_table}
      ORDER BY #{config.foreign_key}, sort_key ASC
    ), new_transitions AS (
      SELECT
        b.id AS #{config.foreign_key},
        NULL::#{config.enum_type} AS from_state,
        #{connection.quote(config.default_state)}::#{config.enum_type} AS to_state,
        COALESCE(ot.sort_key - 10, 10) AS sort_key,
        CASE WHEN ot.to_state IS NULL THEN true ELSE false END AS most_recent,
        b.created_at AS created_at,
        b.updated_at AS updated_at
      FROM #{config.base_table} b
      LEFT JOIN oldest_transition ot ON b.id = ot.#{config.foreign_key}
      WHERE b.id NOT IN (SELECT #{config.foreign_key} FROM existing_initial_transitions)
    )
    INSERT INTO #{config.transitions_table} (#{config.foreign_key}, from_state, to_state, sort_key, most_recent, created_at, updated_at)
    SELECT #{config.foreign_key}, from_state, to_state, sort_key, most_recent, created_at, updated_at
    FROM new_transitions;
    SQL
  end

  def backfill_from_state_for!(prefix, config)
    exec_update <<~SQL
    WITH derived_from_states AS (
      SELECT
        id,
        COALESCE(
          lag(to_state, 1) OVER w,
          CASE WHEN sort_key = 10 AND to_state <> #{connection.quote(config.default_state)}::#{config.enum_type} THEN #{connection.quote(config.default_state)}::#{config.enum_type} END
        ) AS from_state
      FROM #{config.transitions_table}
      WINDOW w AS (
        PARTITION BY #{config.foreign_key}
        ORDER BY sort_key ASC
      )
    )
    UPDATE #{config.transitions_table} t
    SET from_state = d.from_state
    FROM derived_from_states d
    WHERE
      t.id = d.id
      AND
      t.from_state IS DISTINCT FROM d.from_state
    ;
    SQL
  end

  def backfill_from_duration_for!(prefix, config)
    exec_update <<~SQL
    WITH derived_from_durations AS (
      SELECT
        id,
        created_at - lag(created_at, 1) OVER w AS from_duration
      FROM #{config.transitions_table}
      WINDOW w AS (
        PARTITION BY #{config.foreign_key}
        ORDER BY sort_key ASC
      )
    )
    UPDATE #{config.transitions_table} t
    SET from_duration = d.from_duration
    FROM derived_from_durations d
    WHERE
      t.id = d.id
      AND
      t.from_duration IS DISTINCT FROM d.from_duration
      AND
      d.from_duration > INTERVAL '0'
    ;
    SQL
  end

  class MigrationConfig
    include Dry::Initializer[undefined: false].define -> do
      param :prefix, Support::Types::Symbol

      option :default_state, Support::Types::Symbol

      option :enum_type, Support::Types::Symbol, default: proc { :"#{prefix}_state" }

      option :base_table, Support::Types::Symbol, default: proc { prefix.to_s.tableize.to_sym }

      option :foreign_key, Support::Types::Symbol, default: proc { :"#{prefix}_id" }

      option :transitions_table, Support::Types::Symbol, default: proc { :"#{prefix}_transitions" }
    end
  end
end
