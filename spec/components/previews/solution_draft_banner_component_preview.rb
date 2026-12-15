# frozen_string_literal: true

class SolutionDraftBannerComponentPreview < ViewComponent::Preview
  def default
    render(SolutionDraftBannerComponent.new(solution_draft: SolutionDraft.first))
  end
end
