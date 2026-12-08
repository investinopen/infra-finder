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
