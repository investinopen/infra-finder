# frozen_string_literal: true

# @see ::Submittable
module SubmittablePolicy
  extend ActiveSupport::Concern

  def review_submissions? = has_any_admin_access?
end
