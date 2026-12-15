# frozen_string_literal: true

# Marks a page as the preview of a {SolutionDraft} rather than the public listing.
#
# @see SolutionDraftsController
class SolutionDraftBannerComponent < ApplicationComponent
  # @return [SolutionDraft]
  attr_reader :solution_draft

  delegate :draft_number, to: :solution_draft

  # @param [SolutionDraft] solution_draft
  def initialize(solution_draft:)
    @solution_draft = solution_draft
  end

  private

  def heading_id = dom_id(solution_draft, :banner_heading)

  def state = t(".states.#{solution_draft.current_state}")
end
