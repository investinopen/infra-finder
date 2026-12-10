# frozen_string_literal: true

# @see ::Submission
module SubmissionPolicy
  extend ActiveSupport::Concern

  include ImmutablePolicy

  def index? = has_any_admin_access?

  def show? = has_any_admin_access?
end
