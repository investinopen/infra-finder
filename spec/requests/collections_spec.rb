# frozen_string_literal: true

RSpec.describe CollectionsController, type: :request do
  let_it_be(:collection, refind: true) do
    FactoryBot.create :collection, :published, name: "Open Repositories", description: "First paragraph.\n\nSecond <script>alert(1)</script>"
  end

  let_it_be(:published, refind: true) { FactoryBot.create :solution, :published, name: "Published Solution" }
  let_it_be(:unpublished, refind: true) { FactoryBot.create :solution, :unpublished, name: "Hidden Solution" }
  let_it_be(:outside, refind: true) { FactoryBot.create :solution, :published, name: "Outside Solution" }

  describe "GET /collections/:id" do
    let(:main) { response.parsed_body.at_css("main") }

    it "shows the name, description and published solutions to anyone" do
      collection.add_solutions!([published, unpublished])

      get "/collections/open-repositories"

      expect(response).to have_http_status(:ok)
      expect(main.at_css("h1").text).to eq "Open Repositories"
      expect(main.text).to include "First paragraph.", "1 solution", "Published Solution"
      expect(main.text).not_to include "Hidden Solution"
      expect(main.text).not_to include "Outside Solution"
      expect(main.css("script")).to be_blank
    end

    it "offers no comparison, which needs the solutions list" do
      collection.add_solutions!([published])

      get collection_path(collection)

      expect(main.css(".comparison-toggle")).to be_blank
    end

    it "says when there is nothing published to show" do
      get collection_path(collection)

      expect(main.text).to include "This collection has no solutions yet."
    end

    it "is not found while unpublished" do
      collection.unpublished!

      get collection_path(collection)

      expect(response).to have_http_status(:not_found)
    end

    it "is not found for an unknown collection" do
      get collection_path("unknown")

      expect(response).to have_http_status(:not_found)
    end
  end
end
