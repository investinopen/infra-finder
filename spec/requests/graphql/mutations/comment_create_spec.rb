# frozen_string_literal: true

RSpec.describe Mutations::CommentCreate, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation CommentCreate($input: CommentCreateInput!) {
    commentCreate(input: $input) {
      comment {
        ... CommentFragment
      }

      discussion {
        ... DiscussionFragment
      }

      ... ErrorFragment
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

  fragment CommentFragment on Comment {
    ... DiscussionScopedFragment

    identity
    body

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
      slug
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

    transitions {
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

  let_it_be(:provider, refind: true) { FactoryBot.create :provider }

  let_it_be(:editor, refind: true) { FactoryBot.create(:user, :accepted_terms, editor_for: provider) }

  let_it_be(:solution, refind: true) { FactoryBot.create :solution, provider: }

  let_it_be(:subscriber, refind: true) { FactoryBot.create :user, :with_admin, :subscribed_to_all }

  let(:commentable) { solution }

  let(:current_user_id) { current_user.to_encoded_id }

  let_mutation_input!(:commentable_id) { commentable.to_encoded_id }
  let_mutation_input!(:body) { "A comment" }

  let(:expected_identity) { "UNKNOWN" }
  let(:expected_scope) { "GENERAL" }
  let(:expected_target) { "SOLUTION" }
  let(:expected_discussion_from_state) { nil }
  let(:expected_discussion_to_state) { "PENDING" }
  let(:expected_property_name) { nil }
  let(:expected_property_reference) { PropertyReference.find_by!(name: expected_property_name) if expected_property_name.present? }
  let(:new_discussion) { true }
  let(:notifies_subscriber) { true }

  let(:empty_body_shape) do
    gql.mutation(:comment_create, no_errors: false) do |m|
      m[:comment] = be_blank

      m.attribute_errors do |ae|
        ae.error :body, :filled?
      end
    end
  end

  let(:empty_mutation_shape) { gql.empty_mutation :comment_create }

  let(:valid_mutation_shape) do
    discussion_shape = ->(d) do
      d[:scope] = expected_scope
      d[:target] = expected_target
      d[:state] = expected_discussion_to_state

      d.auth_results(can_update: false, can_destroy: false, can_resolve: true, can_reopen: true)

      if expected_scope == "PROPERTY"
        d.prop :property_reference do |p|
          p[:id] = expected_property_reference.to_encoded_id
          p[:slug] = expected_property_reference.system_slug
          p[:name] = expected_property_name
        end
      else
        d[:property_reference] = nil
      end

      d.prop :transitions do |t|
        t.array :nodes do |nodes|
          nodes.item do |trx|
            trx[:id] = be_an_encoded_id
            trx[:from_state] = expected_discussion_from_state
            trx[:to_state] = expected_discussion_to_state
            trx.prop :initiator do |init|
              init.typename("User")
              init[:id] = current_user_id
            end
          end
        end
      end
    end

    gql.mutation(:comment_create) do |m|
      m.prop(:comment) do |c|
        c[:identity] = expected_identity
        c[:scope] = expected_scope
        c[:target] = expected_target
        c[:body] = body

        if expected_scope == "PROPERTY"
          c.prop :property_reference do |p|
            p[:id] = be_an_encoded_id
            p[:name] = expected_property_name
          end
        else
          c[:property_reference] = nil
        end

        c.prop :discussion, &discussion_shape

        c.prop(:author) do |a|
          a[:id] = current_user_id
        end

        c.prop :user do |u|
          u[:id] = current_user_id
        end
      end

      m.prop :discussion, &discussion_shape
    end
  end

  shared_examples_for "an unauthorized mutation" do
    it "is not authorized" do
      expect_request! do |req|
        req.effect! keep_the_same(Comment, :count)
        req.effect! keep_the_same(Discussion, :count)

        req.unauthorized!

        req.data! empty_mutation_shape
      end
    end
  end

  shared_examples_for "a reopenable discussion" do
    context "when the discussion has been resolved" do
      let!(:discussion) { commentable.fetch_discussion!(property_reference: expected_property_reference) }

      let(:new_discussion) { false }

      let(:expected_discussion_from_state) { "RESOLVED" }

      let(:expected_discussion_to_state) { "REOPENED" }

      before do
        discussion.resolve!
      end

      include_examples "a successful mutation"
    end
  end

  shared_examples_for "a successful mutation" do
    it "comments and maybe notifies subscribers" do
      expect_request! do |req|
        req.effect! change(Comment, :count).by(1)

        if new_discussion
          req.effect! change(Discussion, :count).by(1)
        else
          req.effect! keep_the_same(Discussion, :count)
          req.effect! change(Discussion.reopened, :count).by(1)
        end

        if notifies_subscriber
          req.effect! have_enqueued_mail(CommentNotificationsMailer, :created).with(params: hash_including(recipient: subscriber), args: [])
        else
          req.effect! have_enqueued_no_mail
        end

        req.data! valid_mutation_shape
      end
    end
  end

  shared_examples_for "an authorized solution mutation" do
    context "when targeting a solution" do
      include_examples "a successful mutation"

      include_examples "a reopenable discussion"

      context "when the body is blank" do
        let_mutation_input!(:body) { "" }

        it "fails to create a comment" do
          expect_request! do |req|
            req.effect! keep_the_same(Discussion, :count)
            req.effect! keep_the_same(Comment, :count)
            req.effect! have_enqueued_no_mail

            req.data! empty_body_shape
          end
        end
      end

      context "when targeting a solution property" do
        let!(:expected_property_name) { "name" }
        let!(:expected_property_reference) { PropertyReference.find_by!(name: expected_property_name) }
        let(:property_name) { expected_property_name }
        let(:property_slug) { expected_property_reference.system_slug }
        let(:property_id) { expected_property_reference.to_encoded_id }

        let(:expected_scope) { "PROPERTY" }

        where(:case_name, :ref_input_value) do
          [
            ["by name", { name: ref(:expected_property_name) }],
            ["by slug", { slug: ref(:property_slug) }],
            ["by id", { id: ref(:property_id) }],
          ]
        end

        with_them do
          let_mutation_input!(:property_reference) { ref_input_value }

          include_examples "a successful mutation"

          include_examples "a reopenable discussion"
        end
      end
    end
  end

  shared_examples_for "an authorized provider mutation" do
    context "when targeting a provider" do
      let(:expected_target) { "OTHER" }
      let(:commentable) { provider }
      let(:notifies_subscriber) { false }

      include_examples "a successful mutation"
      include_examples "a reopenable discussion"
    end
  end

  shared_examples_for "an authorized user mutation" do
    context "when targeting a user" do
      let(:commentable) { subscriber }

      let(:expected_target) { "OTHER" }

      let(:notifies_subscriber) { false }

      include_examples "a successful mutation"
      include_examples "a reopenable discussion"
    end
  end

  as_a_super_admin_user do
    let(:expected_identity) { "SUPER_ADMIN" }

    include_examples "an authorized solution mutation"
    include_examples "an authorized provider mutation"
    include_examples "an authorized user mutation"
  end

  as_an_admin_user do
    let(:expected_identity) { "ADMIN" }

    include_examples "an authorized solution mutation"
    include_examples "an authorized provider mutation"
    include_examples "an authorized user mutation"
  end

  as_an_editor_user do
    context "when affiliated" do
      let(:current_user) { editor }
      let(:expected_identity) { "EDITOR" }

      include_examples "an authorized solution mutation"

      context "when targeting a provider" do
        let(:commentable) { provider }

        include_examples "an unauthorized mutation"
      end

      context "when targeting a user" do
        let(:commentable) { current_user }

        include_examples "an unauthorized mutation"
      end
    end

    context "when unaffiliated" do
      include_examples "an unauthorized mutation"
    end
  end

  as_an_anonymous_user do
    include_examples "an unauthorized mutation"
  end
end
