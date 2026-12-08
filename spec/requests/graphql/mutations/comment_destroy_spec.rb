# frozen_string_literal: true

RSpec.describe Mutations::CommentDestroy, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation CommentDestroy($input: CommentDestroyInput!) {
    commentDestroy(input: $input) {
      destroyed
      destroyedId

      ... ErrorFragment
    }
  }
  GRAPHQL

  let_it_be(:provider, refind: true) { FactoryBot.create :provider }

  let_it_be(:editor, refind: true) { FactoryBot.create(:user, :accepted_terms, editor_for: provider) }

  let_it_be(:solution, refind: true) { FactoryBot.create :solution, provider: }

  let_it_be(:comment, refind: true) { FactoryBot.create(:comment, commentable: solution, user: editor) }

  let_it_be(:discussion, refind: true) { comment.reload_discussion }

  let_it_be(:discussion_summary, refind: true) { solution.reload_discussion_summary }

  let_mutation_input!(:comment_id) { comment.to_encoded_id }

  let(:empty_mutation_shape) { gql.empty_mutation :comment_destroy }

  let(:destroyed_mutation_shape) do
    gql.mutation(:comment_destroy) do |m|
      m[:destroyed] = true
      m[:destroyed_id] = comment_id
    end
  end

  shared_examples_for "an authorized mutation" do
    it "destroys the comment" do
      expect_request! do |req|
        req.effect! change(Comment, :count).by(-1)
        req.effect! change { discussion_summary.reload.comments_count }.by(-1)
        req.effect! change { discussion.reload.comments_count }.by(-1)

        req.data! destroyed_mutation_shape
      end
    end
  end

  shared_examples_for "an unauthorized mutation" do
    it "is not authorized" do
      expect_request! do |req|
        req.effect! keep_the_same(Comment, :count)
        req.effect! keep_the_same { discussion_summary.reload.comments_count }
        req.effect! keep_the_same { discussion.reload.comments_count }

        req.unauthorized!

        req.data! empty_mutation_shape
      end
    end
  end

  as_an_admin_user do
    include_examples "an authorized mutation"
  end

  context "as the comment's author" do
    let(:current_user) { editor }

    include_examples "an authorized mutation"
  end

  as_an_editor_user do
    include_examples "an unauthorized mutation"
  end

  as_an_anonymous_user do
    include_examples "an unauthorized mutation"
  end
end
