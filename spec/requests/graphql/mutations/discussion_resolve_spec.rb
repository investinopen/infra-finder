# frozen_string_literal: true

RSpec.describe Mutations::DiscussionResolve, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation DiscussionResolve($input: DiscussionResolveInput!) {
    discussionResolve(input: $input) {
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

  let(:expected_to_state) { "RESOLVED" }
  let(:expected_from_state) { "PENDING" }

  let(:idempotent_mutation_shape) do
    gql.mutation(:discussion_resolve) do |m|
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

  let(:resolved_mutation_shape) do
    gql.mutation(:discussion_resolve) do |m|
      m.prop :discussion do |d|
        d[:id] = discussion_id
        d[:state] = "RESOLVED"

        d.prop :transitions do |t|
          t.array :nodes do |nodes|
            nodes.item do |trx|
              trx[:id] = be_an_encoded_id.of_an_existing_model
              trx[:from_state] = expected_from_state
              trx[:to_state] = "RESOLVED"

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
    gql.empty_mutation :discussion_resolve
  end

  shared_examples_for "a successful mutation" do
    let(:expected_shape) { resolved_mutation_shape }

    it "resolves the discussion" do
      expect_request! do |req|
        req.effect! change { discussion.current_state(force_reload: true) }.to("resolved")
        req.effect! change(DiscussionTransition, :count).by(1)

        req.data! expected_shape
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
      include_examples "a successful mutation"
    end

    context "when the discussion has already been resolved" do
      let(:expected_from_state) { "PENDING" }
      let(:expected_to_state) { "RESOLVED" }

      before do
        discussion.resolve!
      end

      include_examples "a no-op mutation"
    end

    context "when the discussion has been reopened" do
      let(:expected_from_state) { "REOPENED" }

      before do
        discussion.resolve!
        discussion.reopen!
      end

      include_examples "a successful mutation"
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
