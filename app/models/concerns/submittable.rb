# frozen_string_literal: true

# @see ::Types::SubmittableType
module Submittable
  extend ActiveSupport::Concern
  extend DefinesMonadicOperation
  extend Support::Typing

  include Submittables::WithKind

  # @see Submissions::Refresh
  # @see Submissions::Refresher
  monadic_operation! def refresh_submissions
    call_operation("submissions.refresh", self)
  end

  # @param [CommonTransition] transition
  # @return [void]
  def after_submittable_transition!(transition)
    state = transition.to_state

    update_columns(state:)

    refresh_submissions!
  end

  module ClassMethods
    def submitted_at_order_column = submission_arel[:submitted_at]

    def submitted_at_order_nulls(**) = :last

    def prepare_order_for_submitted_at = joins(:submission)

    def after_order_for_submitted_at(direction:) = in_default_order
  end
end
