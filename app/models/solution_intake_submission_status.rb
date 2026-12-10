# frozen_string_literal: true

# A live {SubmissionStatus} for a {SolutionIntake}.
class SolutionIntakeSubmissionStatus < ApplicationRecord
  include HasEphemeralSystemSlug
  include SubmissionStatus
  include TimestampScopes
  include View

  self.primary_key = :solution_intake_id

  pg_enum! :state, as: :solution_intake_state, default: :pending, allow_blank: false

  submittable_as! :intake

  belongs_to_readonly :solution_intake, inverse_of: :submission_status
end
