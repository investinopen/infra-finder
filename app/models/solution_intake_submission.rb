# frozen_string_literal: true

# Submission statistics for an individual {SolutionIntake}.
class SolutionIntakeSubmission < ApplicationRecord
  include HasEphemeralSystemSlug
  include Submission
  include TimestampScopes

  pg_enum! :state, as: :solution_intake_state, default: :pending, allow_blank: false

  submittable_as! :intake

  belongs_to :solution_intake, inverse_of: :submission
end
