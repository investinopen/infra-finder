# frozen_string_literal: true

# A live {SubmissionStatus} for a {SolutionDraft}.
class SolutionDraftSubmissionStatus < ApplicationRecord
  include HasEphemeralSystemSlug
  include SubmissionStatus
  include TimestampScopes
  include View

  self.primary_key = :solution_draft_id

  pg_enum! :state, as: :solution_draft_state, default: :pending, allow_blank: false

  submittable_as! :draft

  belongs_to_readonly :solution_draft, inverse_of: :submission_status
end
