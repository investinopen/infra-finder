# frozen_string_literal: true

# @see Discussion
class DiscussionPolicy < ApplicationPolicy
  include DiscussionScopedPolicy

  pre_check :deny_anonymous!

  def comment? = allowed_to?(:comment?, record.commentable)

  def discuss? = allowed_to?(:discuss?, record.commentable)

  alias_rule :show?, :reopen?, :resolve?, to: :discuss?

  def create? = false

  def update? = false

  def destroy? = false
end
