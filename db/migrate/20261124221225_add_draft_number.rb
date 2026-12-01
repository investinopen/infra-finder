# frozen_string_literal: true

class AddDraftNumber < ActiveRecord::Migration[8.1]
  def change
    change_table :solutions do |t|
      t.bigint :draft_number, null: false, default: 0
    end

    change_table :solution_drafts do |t|
      t.bigint :draft_number, null: true

      t.index %i[solution_id draft_number], unique: true, name: "index_solution_drafts_numbered"
    end

    reversible do |dir|
      dir.up do
        say_with_time "Backfilling draft numbers" do
          exec_update <<~SQL
          WITH draft_numberings AS (
            SELECT
              id AS solution_draft_id,
              dense_rank() OVER w AS draft_number
            FROM solution_drafts
            WINDOW w AS (PARTITION BY solution_id ORDER BY created_at ASC, id ASC)
          )
          UPDATE solution_drafts sd
          SET draft_number = dn.draft_number
          FROM draft_numberings dn
          WHERE sd.id = dn.solution_draft_id;
          SQL
        end

        say_with_time "Backfilling solution draft numbers in solutions" do
          exec_update <<~SQL
          WITH latest_drafts AS (
            SELECT
              solution_id,
              MAX(draft_number) AS draft_number
            FROM solution_drafts
            GROUP BY solution_id
          )
          UPDATE solutions s
          SET draft_number = ld.draft_number
          FROM latest_drafts ld
          WHERE s.id = ld.solution_id
          SQL
        end
      end
    end

    change_column_null :solution_drafts, :draft_number, false
  end
end
