# frozen_string_literal: true

# Collections are managed by admins. Their public pages don't go through this policy.
#
# @see Collection
# @see CollectionsController
class CollectionPolicy < ApplicationPolicy
  def create? = has_any_admin_access?

  def update? = has_any_admin_access?

  def destroy? = has_any_admin_access?
end
