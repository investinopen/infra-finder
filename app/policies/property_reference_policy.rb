# frozen_string_literal: true

# @see PropertyReference
class PropertyReferencePolicy < ApplicationPolicy
  include ImmutablePolicy

  def index? = true

  def show? = true

  private

  # @param [ActiveRecord::Relation] relation
  # @return [ActiveRecord::Relation]
  def resolve_scope(relation) = relation.all
end
