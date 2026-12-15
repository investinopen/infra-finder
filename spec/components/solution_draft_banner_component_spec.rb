# frozen_string_literal: true

RSpec.describe SolutionDraftBannerComponent, type: :component do
  let_it_be(:solution_draft, refind: true) { FactoryBot.create :solution_draft, name: "A Draft" }

  SolutionDrafts::StateMachine.states.each do |state|
    it "names the draft and its #{state} state" do
      allow(solution_draft).to receive(:current_state).and_return(state)

      expect(render_inline(described_class.new(solution_draft:)).text)
        .to include "Preview of draft #{solution_draft.draft_number} (#{state.humanize(capitalize: false)})"
    end
  end
end
