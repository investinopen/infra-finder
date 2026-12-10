# frozen_string_literal: true

# A concern for views that act as a live status for {Submittable} {Submission} data.
module SubmissionStatus
  extend ActiveSupport::Concern
  extend Support::Typing

  include Submittables::WithKind
  include Submittables::WithSubmittable
  include View

  included do
    scope :resolved, -> { where(state: %w[approved rejected]) }
  end
end
