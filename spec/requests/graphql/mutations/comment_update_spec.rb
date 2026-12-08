# frozen_string_literal: true

RSpec.describe Mutations::CommentUpdate, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation CommentUpdate($input: CommentUpdateInput!) {
    commentUpdate(input: $input) {
      comment {
        id
        slug
        body
        adminEdited
        edited
      }

      discussion {
        id
        state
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

  let_it_be(:comment_attrs) do
    {
      commentable: solution,
      body: "Initial comment body",
      user: editor_user
    }
  end

  let_it_be(:comment, refind: true) { FactoryBot.create(:comment, **comment_attrs) }

  let_it_be(:discussion, refind: true) { comment.reload_discussion }

  let_mutation_input!(:body) { "Updated comment body" }

  let_mutation_input!(:comment_id) { comment.to_encoded_id }

  let(:expected_admin_edited) { false }

  let(:expected_discussion_state) { "PENDING" }

  let(:valid_mutation_shape) do
    gql.mutation(:comment_update) do |m|
      m.prop(:comment) do |c|
        c[:id] = comment.to_encoded_id
        c[:slug] = comment.system_slug
        c[:body] = body
        c[:edited] = true
        c[:admin_edited] = expected_admin_edited
      end

      m.prop :discussion do |d|
        d[:id] = discussion.to_encoded_id
        d[:state] = expected_discussion_state
      end
    end
  end

  let(:empty_mutation_shape) do
    gql.empty_mutation :comment_update
  end

  shared_examples_for "a successful mutation" do
    let(:expected_shape) { valid_mutation_shape }

    it "updates the comment" do
      expect_request! do |req|
        req.effect! change { comment.reload.edited }.from(false).to(true)
        req.effect! change { comment.reload.body }
        req.effect! keep_the_same { discussion.reload.state }
        req.effect! keep_the_same { discussion.reload.last_commented_at }

        req.data! expected_shape
      end
    end

    context "when the discussion has been resolved" do
      before do
        discussion.resolve!
      end

      let(:expected_discussion_state) { "RESOLVED" }

      it "does not reopen the discussion" do
        expect_request! do |req|
          req.effect! keep_the_same { discussion.reload.state }
          req.effect! keep_the_same { discussion.reload.last_commented_at }

          req.data! expected_shape
        end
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
    include_examples "a successful mutation"
  end

  as_a_super_admin_user do
    let(:expected_admin_edited) { true }

    include_examples "an authorized mutation"
  end

  as_an_admin_user do
    let(:expected_admin_edited) { true }

    include_examples "an authorized mutation"
  end

  as_an_editor_user do
    include_examples "an authorized mutation"
  end

  as_an_anonymous_user do
    include_examples "an unauthorized mutation"
  end
end
