# frozen_string_literal: true

# A concern for policies on records that are not directly mutable through the API.
module ImmutablePolicy
  extend ActiveSupport::Concern

  def create? = false

  def update? = false

  def destroy? = false

  def destroy_all? = false
end
