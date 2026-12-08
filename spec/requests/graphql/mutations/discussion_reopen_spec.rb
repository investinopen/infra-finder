# frozen_string_literal: true

RSpec.describe Mutations::DiscussionReopen, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation DiscussionReopen($input: DiscussionReopenInput!) {
    discussionReopen(input: $input) {
      discussion {
        id
        state

        transitions {
          nodes {
            id
            fromState
            toState

            initiator {
              id
            }
          }
        }
      }

      ... ErrorFragment
    }
  }
  GRAPHQL

  let_it_be(:provider, refind: true) do
    FactoryBot.create(:provider).tap do |provider|
      provider.assign_editor! editor_user
    end
  end

  let_it_be(:solution, refind: true) do
    FactoryBot.create(:solution, provider:)
  end

  let_it_be(:discussion_attrs) do
    {
      commentable: solution
    }
  end

  let_it_be(:discussion, refind: true) { FactoryBot.create(:discussion, **discussion_attrs) }

  let_mutation_input!(:discussion_id) { discussion.to_encoded_id }

  let(:expected_to_state) { "PENDING" }
  let(:expected_from_state) { nil }
  let(:expected_to_transition) { false }

  let(:idempotent_mutation_shape) do
    gql.mutation(:discussion_reopen) do |m|
      m.prop :discussion do |d|
        d[:id] = discussion_id
        d[:state] = expected_to_state

        d.prop :transitions do |t|
          t.array :nodes do |nodes|
            nodes.item do |trx|
              trx[:id] = be_an_encoded_id.of_an_existing_model
              trx[:from_state] = expected_from_state
              trx[:to_state] = expected_to_state

              trx[:initiator] = be_blank
            end
          end
        end
      end
    end
  end

  let(:reopened_mutation_shape) do
    gql.mutation(:discussion_reopen) do |m|
      m.prop :discussion do |d|
        d[:id] = discussion_id
        d[:state] = "REOPENED"

        d.prop :transitions do |t|
          t.array :nodes do |nodes|
            nodes.item do |trx|
              trx[:id] = be_an_encoded_id.of_an_existing_model
              trx[:from_state] = "RESOLVED"
              trx[:to_state] = "REOPENED"

              trx.prop :initiator do |i|
                i[:id] = current_user.to_encoded_id
              end
            end
          end
        end
      end
    end
  end

  let(:empty_mutation_shape) do
    gql.empty_mutation :discussion_reopen
  end

  shared_examples_for "a successful mutation" do
    let(:expected_shape) { valid_mutation_shape }

    it "reopens the discussion" do
      expect_request! do |req|
        req.effect! change { discussion.current_state(force_reload: true) }.to("reopened")
        req.effect! change(DiscussionTransition, :count).by(1)

        req.data! reopened_mutation_shape
      end
    end
  end

  shared_examples_for "a no-op mutation" do
    let(:expected_shape) { idempotent_mutation_shape }

    it "does not do anything" do
      expect_request! do |req|
        req.effect! keep_the_same { discussion.current_state(force_reload: true) }
        req.effect! keep_the_same(DiscussionTransition, :count)

        req.data! expected_shape
      end
    end
  end

  shared_examples_for "an unauthorized mutation" do
    let(:expected_shape) { empty_mutation_shape }

    it "is not authorized" do
      expect_request! do |req|
        req.effect! execute_safely

        req.unauthorized!

        req.data! expected_shape
      end
    end
  end

  shared_examples_for "an authorized mutation" do
    context "when the discussion is pending" do
      include_examples "a no-op mutation"
    end

    context "when the discussion has been resolved" do
      before do
        discussion.resolve!
      end

      include_examples "a successful mutation"
    end

    context "when the discussion has already been reopened" do
      let(:expected_to_state) { "REOPENED" }
      let(:expected_from_state) { "RESOLVED" }

      before do
        discussion.resolve!
        discussion.reopen!
      end

      include_examples "a no-op mutation"
    end
  end

  as_a_super_admin_user do
    include_examples "an authorized mutation"
  end

  as_an_admin_user do
    include_examples "an authorized mutation"
  end

  as_an_editor_user do
    include_examples "an authorized mutation"
  end

  as_an_anonymous_user do
    include_examples "an unauthorized mutation"
  end
end
