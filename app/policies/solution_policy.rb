# frozen_string_literal: true

# @see Solution
class SolutionPolicy < ApplicationPolicy
  include Policies::HidesSolutionValues

  def index? = admin_or_editor?

  def create? = has_any_admin_access?

  def update? = has_any_admin_access?

  def discuss? = admin_or_editor_for_record?

  def comment? = admin_or_editor_for_record?

  def fetch_public? = has_any_admin_access?

  def create_draft? = admin_or_editor_for_record?

  # Published solutions are public, but their hidden values are for admins and editors.
  #
  # @return [Boolean]
  def show_hidden? = admin_or_editor_for_record?

  def publish_all? = has_any_admin_access?

  def unpublish_all? = has_any_admin_access?

  private

  # @param [ActiveRecord::Relation] relation
  # @return [ActiveRecord::Relation]
  def resolve_scope_for_anonymous(relation)
    relation.published
  end

  # @param [ActiveRecord::Relation] relation
  # @return [ActiveRecord::Relation]
  def resolve_scope_for_authenticated(relation)
    relation.published.or(relation.where(id: Solution.with_editor_access_for(user).select(:id)))
  end
end
