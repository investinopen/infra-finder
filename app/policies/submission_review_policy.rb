# frozen_string_literal: true

# @see ::SubmissionReviews::Authorized
# @see ::SubmissionReviews::Root
class SubmissionReviewPolicy < ApplicationPolicy
  include ImmutablePolicy

  def index? = has_any_admin_access?

  def show? = has_any_admin_access?

  def review_submissions? = has_any_admin_access?
end
