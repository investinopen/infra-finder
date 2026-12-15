# frozen_string_literal: true

# Previews a {SolutionDraft} as the public page its {Solution} would have.
#
# @see SolutionDraft
class SolutionDraftsController < ApplicationController
  before_action :authenticate_user!

  uncacheable! :show

  def show
    solution = Solution.friendly.find params.expect(:solution_id)

    @solution_draft = solution.solution_drafts.find_by! draft_number: params.expect(:number)

    raise ActiveRecord::RecordNotFound unless allowed_to?(:show?, @solution_draft)

    page_meta.site_title = t(".site_title", solution_name: @solution_draft.name)

    page_meta.no_index!
  end
end
