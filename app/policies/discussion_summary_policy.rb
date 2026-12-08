# frozen_string_literal: true

# @see DiscussionSummary
class DiscussionSummaryPolicy < ApplicationPolicy
  include CommentableAdjacentPolicy
  include ImmutablePolicy

  pre_check :deny_anonymous!

  pre_check :allow_any_admin!, only: %i[show]
end
