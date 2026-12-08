# frozen_string_literal: true

# @see Comment
class CommentPolicy < ApplicationPolicy
  include DiscussionScopedPolicy

  pre_check :deny_anonymous!

  pre_check :allow_any_admin!, except: %i[batch_action? destroy_all?]

  def index? = has_any_admin_or_editor_access?

  def comment? = allowed_to?(:comment?, record.commentable)

  def discuss? = allowed_to?(:discuss?, record.commentable)

  alias_rule :show?, to: :discuss?

  def create? = allowed_to?(:comment?, record.commentable)

  def update? = comment? && record.user == user

  def destroy? = comment? && record.user == user
end
