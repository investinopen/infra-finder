# frozen_string_literal: true

# A submission represents a table that stores certain submission / review lifecycle
# data for a {Submittable}.
#
# @see ::Types::SubmissionType
module Submission
  extend ActiveSupport::Concern
  extend DefinesMonadicOperation
  extend Support::Typing

  include Submittables::WithKind
  include Submittables::WithSubmittable

  included do
    scope :resolved, -> { where(resolved: true) }
    scope :unresolved, -> { where(resolved: false) }
    scope :since, ->(value) { where(created_at: value...) if value.present? && value.past? }
  end

  # @!attribute [r] overall_wait_duration
  # @return [ActiveSupport::Duration, nil]
  def overall_wait_duration
    wait = wait_duration

    return unless wait.present?

    wait + in_review_duration
  end

  # @!attribute [r] wait_duration
  # @return [ActiveSupport::Duration, nil]
  def wait_duration
    return unless in_review? && submitted_at?

    diff = Time.current - submitted_at

    ActiveSupport::Duration.build(diff)
  end

  module ClassMethods
    def wait_duration_order_expression(direction: "asc")
      expr = arel_literal(%[CASE WHEN state = 'in_review' THEN CURRENT_TIMESTAMP - submitted_at END])

      expr.__send__(direction).nulls_last
    end

    def overall_wait_duration_order_expression(direction: "asc")
      expr = arel_literal(%[CASE WHEN state = 'in_review' THEN (CURRENT_TIMESTAMP - submitted_at) + in_review_duration END])

      expr.__send__(direction).nulls_last
    end
  end
end
