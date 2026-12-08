# frozen_string_literal: true

RSpec.describe "Solution.comments", type: :request, graphql: true do
  let(:query) do
    <<~GRAPHQL
    query($slug: Slug!) {
      solution(slug: $slug) {
        ... CommentableFragment
      }
    }

    fragment AuthorizationResultFragment on AuthorizationResult {
      value
      message
      reasons {
        details
        fullMessages
      }
    }

    fragment CommentableFragment on Commentable {
      canComment {
        ... AuthorizationResultFragment
      }

      canDiscuss {
        ... AuthorizationResultFragment
      }

      comments(perPage: 10) {
        nodes {
          ... CommentFragment
        }
      }

      discussions(perPage: 10) {
        nodes {
          ... DiscussionFragment
        }
      }
    }

    fragment CommentFragment on Comment {
      ... DiscussionScopedFragment

      identity
      body

      canUpdate {
        ... AuthorizationResultFragment
      }

      canDestroy {
        ... AuthorizationResultFragment
      }

      discussion {
        ... DiscussionFragment
      }

      author {
        ... UserFragment
      }

      user {
        ... UserFragment
      }
    }

    fragment DiscussionScopedFragment on DiscussionScoped {
      scope
      target

      propertyReference {
        id
        name
      }
    }

    fragment DiscussionFragment on Discussion {
      ... DiscussionScopedFragment

      id
      state

      canReopen {
        ... AuthorizationResultFragment
      }

      canResolve {
        ... AuthorizationResultFragment
      }

      canUpdate {
        ... AuthorizationResultFragment
      }

      canDestroy {
        ... AuthorizationResultFragment
      }

      transitions(perPage: 10) {
        nodes {
          id
          fromState
          toState
          initiator {
            __typename

            ... on User {
              ... UserFragment
            }
          }
        }
      }
    }

    fragment UserFragment on User {
      id
      email
    }
    GRAPHQL
  end

  let_it_be(:provider, refind: true) { FactoryBot.create :provider }

  let_it_be(:editor, refind: true) { FactoryBot.create(:user, :accepted_terms, editor_for: provider) }

  let_it_be(:solution, refind: true) { FactoryBot.create(:solution, :published, provider:) }

  let_it_be(:comment, refind: true) { FactoryBot.create(:comment, commentable: solution, user: editor) }

  let_it_be(:discussion, refind: true) { comment.discussion }

  let(:graphql_variables) { { slug: solution.system_slug } }

  let(:visible_comments_shape) do
    gql.query do |q|
      q.prop :solution do |s|
        s.auth_results(can_discuss: true, can_comment: true)

        s.prop :comments do |c|
          c.array :nodes do |nodes|
            nodes.item do |comm|
              comm[:identity] = "EDITOR"
              comm[:body] = be_present

              comm.prop :user do |u|
                u[:id] = editor.to_encoded_id
              end
            end
          end
        end
      end
    end
  end

  let(:outsider_comments_shape) do
    gql.query do |q|
      q.prop :solution do |s|
        s.auth_results(can_discuss: false, can_comment: false)

        s.prop :comments do |c|
          c[:nodes] = be_blank
        end
      end
    end
  end

  shared_examples_for "a commenter" do
    it "lists the comments and allows commenting" do
      expect_request! do |req|
        req.data! visible_comments_shape
      end
    end
  end

  shared_examples_for "an outsider" do
    it "lists nothing and refuses commenting" do
      expect_request! do |req|
        req.data! outsider_comments_shape
      end
    end
  end

  as_an_admin_user do
    include_examples "a commenter"
  end

  context "as the solution's editor" do
    let(:current_user) { editor }

    include_examples "a commenter"
  end

  as_an_editor_user do
    include_examples "an outsider"
  end

  as_an_anonymous_user do
    include_examples "an outsider"
  end
end
