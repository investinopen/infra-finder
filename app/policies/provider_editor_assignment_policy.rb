# frozen_string_literal: true

# @see ProviderEditorAssignment
class ProviderEditorAssignmentPolicy < ApplicationPolicy
  def create? = has_any_admin_access?

  def update? = false

  def destroy? = has_any_admin_access?

  private

  # @param [ActiveRecord::Relation] relation
  # @return [ActiveRecord::Relation]
  def resolve_scope_for_authenticated(relation)
    relation.where(user:)
  end
end
