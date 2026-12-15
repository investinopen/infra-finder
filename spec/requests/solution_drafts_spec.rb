# frozen_string_literal: true

RSpec.describe SolutionDraftsController, type: :request, default_auth: true do
  let_it_be(:solution_draft, refind: true) do
    FactoryBot.create(
      :solution_draft,
      solution:,
      name: "Renamed in Draft",
      mission: "A mission only the draft has.",
      website: "https://example.org/draft",
      scoss: true,
      user_contribution_other: "Test other contribution"
    )
  end

  let_it_be(:other_editor, refind: true) do
    FactoryBot.create(:user, :accepted_terms, editor_for: FactoryBot.create(:provider))
  end

  let(:number) { solution_draft.draft_number }

  def preview! = get(solution_draft_path(solution, number))

  describe "GET /solutions/:solution_id/drafts/:number" do
    shared_examples_for "a preview" do
      it "renders the draft's values as the public page, marked as a preview" do
        preview!

        expect(response).to have_http_status(:ok)

        page = response.parsed_body

        expect(page.at_css("h1").text).to eq "Renamed in Draft"
        expect(page.at_css("#mission").text).to include "A mission only the draft has."
        expect(page.css("main").text).to include provider.name, "Preview of draft #{number} (pending)"
        expect(page.at_css("meta[name=robots]")["content"]).to eq "noindex, nofollow"
        expect(page.css(".claim-alert")).to be_blank
        expect(response.headers["Cache-Control"]).to include "no-store"
      end
    end

    shared_examples_for "a missing page" do
      it "is not found" do
        preview!

        expect(response).to have_http_status(:not_found)
      end
    end

    context "as an admin" do
      before { sign_in admin }

      it_behaves_like "a preview"

      it "leaves the public page as it was" do
        solution.update_columns(publication: "published")

        get solution_path(solution)

        expect(response.parsed_body.at_css("h1").text).to eq solution.name
      end

      it "renders a draft with every required property filled in" do
        solution_draft.update!(complete_solution_attributes(:draft).without(:name))

        preview!

        expect(response).to have_http_status(:ok)
        expect(response.parsed_body.css("main").text).to include solution_draft.maintenance_status.name
      end

      context "when the draft has been rejected" do
        before do
          solution_draft.transition_to! :in_review
          solution_draft.transition_to! :rejected
        end

        it "still renders, with its state" do
          preview!

          expect(response.body).to include "Preview of draft #{number} (rejected)"
        end
      end

      context "with a number the solution has no draft for" do
        let(:number) { 99 }

        it_behaves_like "a missing page"
      end

      context "with the number of another solution's draft" do
        it "is not found" do
          get solution_draft_path(FactoryBot.create(:solution), number)

          expect(response).to have_http_status(:not_found)
        end
      end
    end

    context "as a super admin" do
      before { sign_in super_admin }

      it_behaves_like "a preview"
    end

    context "as an editor of the solution's provider" do
      before { sign_in editor }

      it_behaves_like "a preview"
    end

    context "as an editor of another provider" do
      before { sign_in other_editor }

      it_behaves_like "a missing page"
    end

    context "as a regular user" do
      before { sign_in regular_user }

      it_behaves_like "a missing page"
    end

    context "as an anonymous visitor" do
      it "asks them to sign in" do
        preview!

        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end
end
