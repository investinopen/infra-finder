# frozen_string_literal: true

RSpec.describe ::Filtering::Scopes::Discussions, type: :filter_scope do
  include_examples "filter scope default tests"

  let_it_be(:solution) { FactoryBot.create(:solution) }
  let_it_be(:solution_draft) { solution.create_draft! }
  let_it_be(:property_reference) { FactoryBot.create(:property_reference) }
  let_it_be(:general_discussion, refind: true) { FactoryBot.create(:discussion, commentable: solution) }
  let_it_be(:property_discussion, refind: true) { FactoryBot.create(:discussion, commentable: solution, property_reference:) }
  let_it_be(:draft_discussion) { FactoryBot.create(:discussion, commentable: solution_draft) }

  context "when filtering by state" do
    let_it_be(:resolved_discussion) { FactoryBot.create(:discussion, :resolved) }

    let_filter_arg!(:state_filter, key: :in_state) { ["resolved"] }

    it "includes only discussions in the specified state" do
      expect_running.to include(resolved_discussion).and(exclude(general_discussion, property_discussion, draft_discussion))
    end
  end

  context "when filtering by scope" do
    let_filter_arg!(:scope_filter, key: :scope) { ["property"] }

    it "includes only discussions with the specified scope" do
      expect_running.to include(property_discussion).and(exclude(general_discussion, draft_discussion))
    end
  end

  context "when filtering by target" do
    let_filter_arg!(:target_filter, key: :target) { ["solution"] }

    it "includes only discussions with the specified target" do
      expect_running.to include(general_discussion, property_discussion).and(exclude(draft_discussion))
    end
  end

  context "when filtering by commentable" do
    let_filter_arg!(:commentable_filter, key: :commentable) { [solution] }

    it "includes only discussions for the specified commentable" do
      expect_running.to include(general_discussion, property_discussion).and(exclude(draft_discussion))
    end
  end

  context "when filtering by property reference" do
    let_it_be(:other_property_discussion) do
      FactoryBot.create(:discussion, commentable: solution, property_reference: FactoryBot.create(:property_reference))
    end

    let_filter_arg!(:property_reference_filter, key: :property_reference) { [property_reference] }

    it "includes only discussions for the specified property reference" do
      expect_running.to include(property_discussion).and(exclude(general_discussion, draft_discussion, other_property_discussion))
    end
  end

  %i[last_commented_at last_resolved_at last_reopened_at].each do |timestamp|
    context "when filtering by #{timestamp}" do
      before do
        general_discussion.update_columns(timestamp => 2.days.ago)
        property_discussion.update_columns(timestamp => 1.day.ago)
      end

      let_filter_arg!(:timestamp_filter, key: timestamp) { { gteq: 1.5.days.ago.iso8601 } }

      it "includes only discussions with #{timestamp} after the specified time" do
        expect_running.to include(property_discussion).and(exclude(general_discussion, draft_discussion))
      end
    end
  end

  context "when filtering by timestamps" do
    before do
      general_discussion.update_columns(created_at: 2.days.ago, updated_at: 1.day.ago)
      property_discussion.update_columns(created_at: 1.day.ago, updated_at: Time.current)
    end

    context "with created_at filter" do
      let_filter_arg!(:created_at_filter, key: :created_at) { { gteq: 1.5.days.ago.iso8601 } }

      it "includes only discussions created after the specified time" do
        expect_running.to include(property_discussion).and(exclude(general_discussion))
      end
    end

    context "with updated_at filter" do
      let_filter_arg!(:updated_at_filter, key: :updated_at) { { lt: 12.hours.ago.iso8601 } }

      it "includes only discussions updated before the specified time" do
        expect_running.to include(general_discussion).and(exclude(property_discussion))
      end
    end
  end
end
