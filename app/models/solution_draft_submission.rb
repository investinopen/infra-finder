# frozen_string_literal: true

# Submission statistics for an individual {SolutionDraft}.
class SolutionDraftSubmission < ApplicationRecord
  include HasEphemeralSystemSlug
  include Submission
  include TimestampScopes

  pg_enum! :state, as: :solution_draft_state, default: :pending, allow_blank: false

  submittable_as! :draft

  belongs_to :solution_draft, inverse_of: :submission
end
