WITH base AS (
  SELECT
    id AS solution_intake_id,
    'SolutionIntake' AS submittable_type,
    id AS submittable_id,
    state,
    state IN ('approved', 'rejected') AS resolved,
    solution_id,
    created_at AS created_at,
    updated_at AS base_updated_at
  FROM solution_intakes
), transition_stats AS (
  SELECT
    solution_intake_id,
    COUNT(*) FILTER (WHERE from_state = 'in_review' AND to_state = 'pending') AS revision_cycles_count,
    COUNT(*) FILTER (WHERE to_state = 'in_review') AS submissions_count,
    SUM(from_duration) FILTER (WHERE from_state = 'in_review') AS in_review_duration,
    MIN(created_at) FILTER (WHERE to_state = 'in_review') AS first_submitted_at,
    MAX(created_at) FILTER (WHERE to_state = 'in_review') AS submitted_at,
    MAX(created_at) FILTER (WHERE to_state = 'approved') AS approved_at,
    MAX(created_at) FILTER (WHERE to_state = 'rejected') AS rejected_at,
    MAX(created_at) FILTER (WHERE to_state = 'approved' AND most_recent) - MIN(created_at) AS approved_duration,
    MAX(created_at) FILTER (WHERE to_state = 'rejected' AND most_recent) - MIN(created_at) AS rejected_duration,
    MAX(created_at) FILTER (WHERE to_state IN ('approved', 'rejected') AND most_recent) - MIN(created_at) AS resolved_duration,
    MAX(created_at) FILTER (WHERE from_state IS NOT NULL) AS last_transition_at
  FROM solution_intake_transitions
  GROUP BY solution_intake_id
), submissions AS (
  SELECT
    solution_intake_id,
    submittable_type,
    submittable_id,
    solution_id,
    state,
    resolved,
    derived.revision_cycles_count,
    derived.submissions_count,
    derived.in_review_duration,
    approved_duration,
    rejected_duration,
    resolved_duration,
    first_submitted_at,
    submitted_at,
    approved_at,
    rejected_at,
    GREATEST(approved_at, rejected_at) AS resolved_at,
    last_transition_at,
    created_at,
    GREATEST(base_updated_at, last_transition_at) AS updated_at
  FROM base
  LEFT JOIN transition_stats USING (solution_intake_id)
  LEFT JOIN LATERAL (
    SELECT
      COALESCE(revision_cycles_count, 0) AS revision_cycles_count,
      COALESCE(submissions_count, 0) AS submissions_count,
      COALESCE(in_review_duration, INTERVAL '0') AS in_review_duration
  ) derived ON true
)
MERGE INTO solution_intake_submissions AS tgt
USING submissions AS src
ON tgt.solution_intake_id = src.solution_intake_id
WHEN MATCHED
  AND (
    src.state <> tgt.state
    OR
    src.resolved <> tgt.resolved
    OR
    src.revision_cycles_count <> tgt.revision_cycles_count
    OR
    src.submissions_count <> tgt.submissions_count
    OR
    src.in_review_duration <> tgt.in_review_duration
    OR
    src.approved_duration IS DISTINCT FROM tgt.approved_duration
    OR
    src.rejected_duration IS DISTINCT FROM tgt.rejected_duration
    OR
    src.resolved_duration IS DISTINCT FROM tgt.resolved_duration
    OR
    src.first_submitted_at IS DISTINCT FROM tgt.first_submitted_at
    OR
    src.submitted_at IS DISTINCT FROM tgt.submitted_at
    OR
    src.approved_at IS DISTINCT FROM tgt.approved_at
    OR
    src.rejected_at IS DISTINCT FROM tgt.rejected_at
    OR
    src.resolved_at IS DISTINCT FROM tgt.resolved_at
    OR
    src.last_transition_at IS DISTINCT FROM tgt.last_transition_at
  )
  THEN
    UPDATE SET
      state = src.state,
      resolved = src.resolved,
      revision_cycles_count = src.revision_cycles_count,
      submissions_count = src.submissions_count,
      in_review_duration = src.in_review_duration,
      approved_duration = src.approved_duration,
      rejected_duration = src.rejected_duration,
      resolved_duration = src.resolved_duration,
      first_submitted_at = src.first_submitted_at,
      submitted_at = src.submitted_at,
      approved_at = src.approved_at,
      rejected_at = src.rejected_at,
      resolved_at = src.resolved_at,
      last_transition_at = src.last_transition_at,
      updated_at = CURRENT_TIMESTAMP
  WHEN NOT MATCHED THEN
    INSERT (
      solution_intake_id,
      submittable_type,
      submittable_id,
      solution_id,
      state,
      resolved,
      revision_cycles_count,
      submissions_count,
      in_review_duration,
      approved_duration,
      rejected_duration,
      resolved_duration,
      first_submitted_at,
      submitted_at,
      approved_at,
      rejected_at,
      resolved_at,
      last_transition_at,
      created_at,
      updated_at
    )
    VALUES (
      src.solution_intake_id,
      src.submittable_type,
      src.submittable_id,
      src.solution_id,
      src.state,
      src.resolved,
      src.revision_cycles_count,
      src.submissions_count,
      src.in_review_duration,
      src.approved_duration,
      src.rejected_duration,
      src.resolved_duration,
      src.first_submitted_at,
      src.submitted_at,
      src.approved_at,
      src.rejected_at,
      src.resolved_at,
      src.last_transition_at,
      src.created_at,
      src.updated_at
    )
;
