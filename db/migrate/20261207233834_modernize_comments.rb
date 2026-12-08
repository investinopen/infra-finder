# frozen_string_literal: true

class ModernizeComments < ActiveRecord::Migration[8.1]
  POPULATE_DISCUSSION_SUMMARIES = <<~SQL
  WITH comment_stats AS (
    SELECT
      commentable_type,
      commentable_id,
      COUNT(*) AS comments_count,
      COUNT(*) FILTER (WHERE scope = 'general') AS general_comments_count,
      COUNT(*) FILTER (WHERE scope = 'property') AS property_comments_count,
      MIN(created_at) AS first_commented_at,
      MAX(created_at) AS last_commented_at
    FROM comments
    GROUP BY commentable_type, commentable_id
  ), discussion_stats AS (
    SELECT
      commentable_type,
      commentable_id,
      COUNT(*) FILTER (WHERE state IN ('pending', 'reopened')) AS active_discussions_count,
      COUNT(*) FILTER (WHERE state = 'pending') AS pending_discussions_count,
      COUNT(*) FILTER (WHERE state = 'resolved') AS resolved_discussions_count,
      COUNT(*) FILTER (WHERE state = 'reopened') AS reopened_discussions_count,
      MAX(last_commented_at) AS last_commented_at,
      MAX(last_resolved_at) AS last_resolved_at,
      MAX(last_reopened_at) AS last_reopened_at,
      MIN(created_at) AS discussion_opened_at,
      MAX(created_at) AS discussion_updated_at
    FROM discussions
    GROUP BY commentable_type, commentable_id
  ), composed AS (
    SELECT
      commentable_type,
      commentable_id,
      CASE
      WHEN COALESCE(discussion_stats.active_discussions_count, 0) > 0 THEN 'active'
      WHEN COALESCE(discussion_stats.resolved_discussions_count, 0) > 0 OR COALESCE(comment_stats.comments_count, 0) > 0 THEN 'resolved'
      ELSE 'inactive'
      END::public.discussion_summary_state AS state,
      CASE commentable_type
      WHEN 'Solution' then 'solution'
      WHEN 'SolutionDraft' then 'solution_draft'
      WHEN 'SolutionIntake' then 'solution_intake'
      ELSE
        'other'
      END::public.discussion_target AS target,
      COALESCE(comment_stats.comments_count, 0) AS comments_count,
      COALESCE(comment_stats.general_comments_count, 0) AS general_comments_count,
      COALESCE(comment_stats.property_comments_count, 0) AS property_comments_count,
      COALESCE(discussion_stats.active_discussions_count, 0) AS active_discussions_count,
      COALESCE(discussion_stats.pending_discussions_count, 0) AS pending_discussions_count,
      COALESCE(discussion_stats.resolved_discussions_count, 0) AS resolved_discussions_count,
      COALESCE(discussion_stats.reopened_discussions_count, 0) AS reopened_discussions_count,
      GREATEST(comment_stats.last_commented_at, discussion_stats.last_commented_at) AS last_commented_at,
      discussion_stats.last_resolved_at,
      discussion_stats.last_reopened_at,
      LEAST(comment_stats.first_commented_at, discussion_stats.discussion_opened_at) AS created_at,
      GREATEST(comment_stats.last_commented_at, discussion_stats.discussion_updated_at) AS updated_at
    FROM comment_stats
    FULL OUTER JOIN discussion_stats
    USING (commentable_type, commentable_id)
  )
  MERGE INTO discussion_summaries AS target
  USING composed AS source
  ON target.commentable_type = source.commentable_type AND target.commentable_id = source.commentable_id
  WHEN MATCHED
    AND (
      target.state <> source.state
      OR
      target.target <> source.target
      OR
      target.comments_count <> source.comments_count
      OR
      target.general_comments_count <> source.general_comments_count
      OR
      target.property_comments_count <> source.property_comments_count
      OR
      target.active_discussions_count <> source.active_discussions_count
      OR
      target.pending_discussions_count <> source.pending_discussions_count
      OR
      target.resolved_discussions_count <> source.resolved_discussions_count
      OR
      target.reopened_discussions_count <> source.reopened_discussions_count
      OR
      target.last_commented_at IS DISTINCT FROM source.last_commented_at
      OR
      target.last_resolved_at IS DISTINCT FROM source.last_resolved_at
      OR
      target.last_reopened_at IS DISTINCT FROM source.last_reopened_at
    )
    THEN
    UPDATE SET
      state = source.state,
      target = source.target,
      comments_count = source.comments_count,
      general_comments_count = source.general_comments_count,
      property_comments_count = source.property_comments_count,
      active_discussions_count = source.active_discussions_count,
      pending_discussions_count = source.pending_discussions_count,
      resolved_discussions_count = source.resolved_discussions_count,
      reopened_discussions_count = source.reopened_discussions_count,
      last_commented_at = source.last_commented_at,
      last_resolved_at = source.last_resolved_at,
      last_reopened_at = source.last_reopened_at,
      created_at = LEAST(target.created_at, source.created_at),
      updated_at = GREATEST(target.updated_at, source.updated_at)
  WHEN NOT MATCHED THEN
    INSERT (
      commentable_type,
      commentable_id,
      state,
      target,
      comments_count,
      general_comments_count,
      property_comments_count,
      active_discussions_count,
      pending_discussions_count,
      resolved_discussions_count,
      reopened_discussions_count,
      last_commented_at,
      last_resolved_at,
      last_reopened_at,
      created_at,
      updated_at
    )
    VALUES (
      source.commentable_type,
      source.commentable_id,
      source.state,
      source.target,
      source.comments_count,
      source.general_comments_count,
      source.property_comments_count,
      source.active_discussions_count,
      source.pending_discussions_count,
      source.resolved_discussions_count,
      source.reopened_discussions_count,
      source.last_commented_at,
      source.last_resolved_at,
      source.last_reopened_at,
      source.created_at,
      source.updated_at
    );
  SQL

  def change
    create_enum :discussion_scope, %w[general property]
    create_enum :discussion_target, %w[solution solution_draft solution_intake other]
    create_enum :discussion_state, %w[pending resolved reopened]
    create_enum :discussion_summary_state, %w[active resolved inactive]
    create_enum :commenter_identity, %w[super_admin admin editor unknown]

    create_table :discussions, id: :uuid do |t|
      t.enum :scope, enum_type: :discussion_scope, null: false, default: "general"
      t.enum :state, enum_type: :discussion_state, null: false, default: "pending"
      t.enum :target, enum_type: :discussion_target, null: false, default: "other"

      t.references :commentable, null: false, polymorphic: true, type: :uuid
      t.references :property_reference, null: true, type: :uuid, foreign_key: { on_delete: :restrict }
      t.references :solution, null: true, type: :uuid, foreign_key: { on_delete: :cascade }
      t.references :solution_draft, null: true, type: :uuid, foreign_key: { on_delete: :cascade }
      t.references :solution_intake, null: true, type: :uuid, foreign_key: { on_delete: :cascade }

      t.bigint :comments_count, null: false, default: 0

      t.boolean :legacy, null: false, default: false

      t.timestamp :last_commented_at, null: true
      t.timestamp :last_reopened_at, null: true
      t.timestamp :last_resolved_at, null: true

      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }

      t.index %i[commentable_type commentable_id], unique: true,
        where: %[scope = 'general'],
        name: "index_discussions_unique_for_general"

      t.index %i[commentable_type commentable_id property_reference_id], unique: true,
        where: %[scope = 'property'],
        name: "index_discussions_unique_for_property"

      t.check_constraint <<~SQL, name: "chk_general_discussion_has_no_property"
        CASE
        WHEN scope = 'general' THEN property_reference_id IS NULL
        ELSE
          true
        END
      SQL

      t.check_constraint <<~SQL, name: "chk_property_discussion_has_property"
        CASE
        WHEN scope = 'property' THEN property_reference_id IS NOT NULL
        ELSE
          true
        END
      SQL
    end

    build_transition_table_for(:discussion)

    create_table :comments, id: :uuid do |t|
      t.enum :scope, enum_type: :discussion_scope, null: false, default: "general"
      t.enum :target, enum_type: :discussion_target, null: false, default: "other"
      t.enum :identity, enum_type: :commenter_identity, null: false, default: "unknown"

      t.references :commentable, null: false, polymorphic: true, type: :uuid
      t.references :discussion, null: true, type: :uuid, foreign_key: { on_delete: :nullify }
      t.references :property_reference, null: true, type: :uuid, foreign_key: { on_delete: :restrict }
      t.references :solution, null: true, type: :uuid, foreign_key: { on_delete: :cascade }
      t.references :solution_draft, null: true, type: :uuid, foreign_key: { on_delete: :cascade }
      t.references :solution_intake, null: true, type: :uuid, foreign_key: { on_delete: :cascade }
      t.references :user, null: true, type: :uuid, foreign_key: { on_delete: :nullify }

      t.boolean :edited, null: false, default: false
      t.boolean :admin_edited, null: false, default: false
      t.boolean :legacy, null: false, default: false

      t.text :body, null: false, default: ""

      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }

      t.check_constraint <<~SQL, name: "chk_general_comment_has_no_property"
        CASE
        WHEN scope = 'general' THEN property_reference_id IS NULL
        ELSE
          true
        END
      SQL

      t.check_constraint <<~SQL, name: "chk_property_comment_has_property"
        CASE
        WHEN scope = 'property' THEN property_reference_id IS NOT NULL
        ELSE
          true
        END
      SQL
    end

    migrate_active_admin_comments!

    backfill_discussions!

    change_column_null :comments, :discussion_id, false

    create_table :discussion_summaries, id: :uuid do |t|
      t.enum :state, enum_type: :discussion_summary_state, null: false, default: "inactive"
      t.enum :target, enum_type: :discussion_target, null: false, default: "other"

      t.references :commentable, null: false, polymorphic: true, type: :uuid, index: { unique: true }

      t.bigint :comments_count, null: false, default: 0
      t.bigint :general_comments_count, null: false, default: 0
      t.bigint :property_comments_count, null: false, default: 0

      t.bigint :active_discussions_count, null: false, default: 0

      t.bigint :pending_discussions_count, null: false, default: 0
      t.bigint :resolved_discussions_count, null: false, default: 0
      t.bigint :reopened_discussions_count, null: false, default: 0

      t.timestamp :last_commented_at
      t.timestamp :last_resolved_at
      t.timestamp :last_reopened_at

      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }
    end

    reversible do |dir|
      dir.up do
        exec_update POPULATE_DISCUSSION_SUMMARIES
      end
    end
  end

  private

  def build_transition_table_for(base)
    enum_type = :"#{base}_state"

    create_table :"#{base}_transitions", id: :uuid do |t|
      t.references base, null: false, type: :uuid, foreign_key: { on_delete: :cascade }, index: false
      t.references :initiator, null: true, type: :uuid, polymorphic: true
      t.boolean :most_recent, null: false
      t.integer :sort_key, null: false
      t.enum :from_state, enum_type:, null: true
      t.enum :to_state, enum_type:, null: false
      t.jsonb :metadata

      t.timestamps null: false, default: -> { "CURRENT_TIMESTAMP" }

      t.index %I(#{base}_id sort_key), unique: true, name: "idx_#{base}_transitions_parent_sort"
      t.index %I(#{base}_id most_recent), unique: true, where: "most_recent", name: "idx_#{base}_transitions_parent_most_recent"
    end
  end

  # @return [void]
  def migrate_active_admin_comments!
    reversible do |dir|
      dir.up do
        exec_update <<~SQL
        WITH existing_resources AS (
          SELECT
            'SolutionDraft' AS resource_type,
            sd.id AS resource_id,
            'solution_draft'::public.discussion_target AS target,
            sd.solution_id AS solution_id,
            sd.id AS solution_draft_id
          FROM solution_drafts sd
          WHERE sd.id IN (SELECT DISTINCT resource_id FROM active_admin_comments WHERE resource_type = 'SolutionDraft')
          UNION ALL
          SELECT
            'Solution' AS resource_type,
            s.id AS resource_id,
            'solution'::public.discussion_target AS target,
            s.id AS solution_id,
            null::uuid AS solution_draft_id
          FROM solutions s
          WHERE s.id IN (SELECT DISTINCT resource_id FROM active_admin_comments WHERE resource_type = 'Solution')
          UNION ALL
          SELECT
            'User' AS resource_type,
            u.id AS resource_id,
            'other'::public.discussion_target AS target,
            null::uuid AS solution_id,
            null::uuid AS solution_draft_id
          FROM users u
          WHERE u.id IN (SELECT DISTINCT resource_id FROM active_admin_comments WHERE resource_type = 'User')
          UNION ALL
          SELECT
            'Provider' AS resource_type,
            p.id AS resource_id,
            'other'::public.discussion_target AS target,
            null::uuid AS solution_id,
            null::uuid AS solution_draft_id
          FROM providers p
          WHERE p.id IN (SELECT DISTINCT resource_id FROM active_admin_comments WHERE resource_type = 'Provider')
        ), aa_comments AS (
          SELECT
            'general'::public.discussion_scope AS scope,
            existing_resources.target AS target,
            CASE u.kind
            WHEN 'super_admin' THEN 'super_admin'
            WHEN 'admin' THEN 'admin'
            WHEN 'editor' THEN 'editor'
            ELSE 'unknown'
            END::public.commenter_identity AS identity,
            aac.resource_type AS commentable_type,
            aac.resource_id AS commentable_id,
            existing_resources.solution_id AS solution_id,
            existing_resources.solution_draft_id AS solution_draft_id,
            CASE
            WHEN author_type = 'User' AND author_id IN (SELECT id FROM users) THEN author_id
            ELSE null END AS user_id,
            (aac.updated_at - aac.created_at) > INTERVAL '1 minute' AS edited,
            TRUE as legacy,
            aac.body,
            aac.created_at,
            aac.updated_at
          FROM active_admin_comments aac
          INNER JOIN existing_resources USING (resource_type, resource_id)
          LEFT OUTER JOIN users u ON aac.author_type = 'User' AND aac.author_id = u.id
          WHERE aac.resource_type IS NOT NULL AND aac.resource_id IS NOT NULL
        )
        INSERT INTO comments (
          scope,
          target,
          identity,
          commentable_type,
          commentable_id,
          solution_id,
          solution_draft_id,
          user_id,
          edited,
          legacy,
          body,
          created_at,
          updated_at
        )
        SELECT
          scope,
          target,
          identity,
          commentable_type,
          commentable_id,
          solution_id,
          solution_draft_id,
          user_id,
          edited,
          legacy,
          body,
          created_at,
          updated_at
        FROM aa_comments;
        SQL
      end
    end
  end

  # @return [void]
  def backfill_discussions!
    reversible do |dir|
      dir.up do
        exec_update <<~SQL
        WITH backfilled_discussions AS (
          SELECT
            commentable_type,
            commentable_id,
            MAX(target) AS target,
            COUNT(*) AS comments_count,
            TRUE as legacy,
            MAX(updated_at) AS last_commented_at,
            MIN(created_at) AS created_at,
            MAX(updated_at) AS updated_at
          FROM comments
          WHERE scope = 'general'
          GROUP BY commentable_type, commentable_id
        )
        INSERT INTO discussions (
          commentable_type,
          commentable_id,
          target,
          comments_count,
          legacy,
          last_commented_at,
          created_at,
          updated_at
        )
        SELECT
          commentable_type,
          commentable_id,
          target,
          comments_count,
          legacy,
          last_commented_at,
          created_at,
          updated_at
        FROM backfilled_discussions;
        SQL

        exec_update <<~SQL
        WITH initial_trx AS (
          SELECT
            d.id AS discussion_id,
            NULL::public.discussion_state AS from_state,
            'pending'::public.discussion_state AS to_state,
            10 AS sort_key,
            TRUE AS most_recent,
            d.created_at AS created_at,
            d.created_at AS updated_at
          FROM discussions d
        )
        INSERT INTO discussion_transitions(
          discussion_id,
          from_state,
          to_state,
          sort_key,
          most_recent,
          created_at,
          updated_at
        )
        SELECT
          discussion_id,
          from_state,
          to_state,
          sort_key,
          most_recent,
          created_at,
          updated_at
        FROM initial_trx;
        SQL

        exec_update <<~SQL
        WITH discs AS (
          SELECT DISTINCT ON (commentable_type, commentable_id)
            id AS discussion_id,
            commentable_type,
            commentable_id
          FROM discussions
        )
        UPDATE comments c SET discussion_id = d.discussion_id
        FROM discs d
        WHERE
          c.commentable_type = d.commentable_type
          AND
          c.commentable_id = d.commentable_id
        ;
        SQL
      end
    end
  end
end
