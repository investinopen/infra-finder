SELECT
  solution_intake_id,
  solution_id,
  state,
  wait_duration,
  in_review_duration + wait_duration AS overall_wait_duration,
  created_at,
  updated_at
FROM solution_intake_submissions
LEFT JOIN LATERAL (
  SELECT
    CASE state
    WHEN 'in_review' THEN
      CURRENT_TIMESTAMP - submitted_at
    ELSE NULL
    END AS wait_duration
) waiting ON true
