# frozen_string_literal: true

RSpec.describe LocationsConfig do
  include Anyway::Testing::Helpers

  around do |example|
    with_env("LOCATIONS_ADMIN_SPA" => admin_spa) do
      example.run
    end
  end

  describe ".admin_spa_origin" do
    context "without an admin SPA" do
      let(:admin_spa) { "" }

      it "raises an error" do
        expect do
          described_class.admin_spa_origin
        end.to raise_error(Anyway::Config::ValidationError, /admin_spa/)
      end
    end

    context "with an admin SPA under a path" do
      let(:admin_spa) { "https://example.org/admin" }

      it { expect(described_class.admin_spa_origin).to eq "https://example.org" }
    end

    context "with a non-default port" do
      let(:admin_spa) { "http://localhost:5173" }

      it { expect(described_class.admin_spa_origin).to eq "http://localhost:5173" }
    end
  end

  describe ".admin_spa_home_url" do
    context "without a trailing slash" do
      let(:admin_spa) { "http://localhost:5173" }

      it { expect(described_class.admin_spa_home_url).to eq "http://localhost:5173/" }
    end

    context "with a trailing slash" do
      let(:admin_spa) { "https://example.org/admin/" }

      it { expect(described_class.admin_spa_home_url).to eq "https://example.org/admin/" }
    end
  end
end
