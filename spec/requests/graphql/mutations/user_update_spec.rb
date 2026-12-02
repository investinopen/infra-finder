# frozen_string_literal: true

RSpec.describe Mutations::UserUpdate, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation UserUpdate($input: UserUpdateInput!) {
    userUpdate(input: $input) {
      user {
        email
        unconfirmedEmail
        name
        kind
      }

      roleChange {
        changed

        admin {
          ... DiffableFragment
        }

        kind {
          ... DiffableFragment
        }

        superAdmin {
          ... DiffableFragment
        }
      }

      ... ErrorFragment
    }
  }

  fragment DiffableFragment on Diffable {
    changed
    name
    nullable
  }

  GRAPHQL

  let_it_be(:provider, refind: true) { FactoryBot.create(:provider) }

  let_it_be(:target_user, refind: true) { FactoryBot.create(:user, :accepted_terms, editor_for: provider) }

  let_mutation_input!(:user_id) { target_user.to_encoded_id }

  let_mutation_input!(:admin) { target_user.admin }
  let_mutation_input!(:super_admin) { target_user.super_admin }

  let(:expected_name) { target_user.name }
  let(:expected_kind) { "EDITOR" }
  let(:expected_email) { target_user.email }
  let(:expected_new_password) { nil }
  let(:expected_unconfirmed_email) { nil }

  let(:empty_mutation_shape) { gql.empty_mutation :user_update }

  let(:admin_changed) { target_user.admin != admin }
  let(:email_changed) { false }
  let(:kind_changed) { admin_changed || super_admin_changed }
  let(:name_changed) { target_user.name != expected_name }
  let(:password_changed) { !expected_new_password.nil? }
  let(:super_admin_changed) { target_user.super_admin? != super_admin }
  let(:role_changed) { admin_changed || super_admin_changed }

  let(:valid_mutation_shape) do
    gql.mutation(:user_update) do |m|
      m.prop(:user) do |u|
        u[:email] = expected_email
        u[:unconfirmed_email] = expected_unconfirmed_email
        u[:name] = expected_name
        u[:kind] = expected_kind
      end

      m.prop :role_change do |rc|
        rc[:changed] = role_changed

        rc.prop :admin do |diff|
          diff[:changed] = admin_changed
        end

        rc.prop :kind do |diff|
          diff[:changed] = kind_changed
        end

        rc.prop :super_admin do |diff|
          diff[:changed] = super_admin_changed
        end
      end
    end
  end

  let(:invalid_password_shape) do
    gql.mutation(:user_update, no_errors: false) do |m|
      m[:user] = be_blank

      m.attribute_errors do |ae|
        ae.error :password_confirmation, :must_match_password
      end
    end
  end

  shared_examples_for "a successful update" do
    it "updates the user with the expected changes" do
      expect_request! do |req|
        if admin_changed
          req.effect! change { target_user.reload.admin? }
        else
          req.effect! keep_the_same { target_user.reload.admin? }
        end

        req.effect! keep_the_same { target_user.reload.email }

        if email_changed
          req.effect! change { target_user.reload.unconfirmed_email }.to(expected_unconfirmed_email)
        else
          req.effect! keep_the_same { target_user.reload.unconfirmed_email }
        end

        if kind_changed
          req.effect! change { target_user.reload.kind }
        else
          req.effect! keep_the_same { target_user.reload.kind }
        end

        if name_changed
          req.effect! change { target_user.reload.name }.to(expected_name)
        else
          req.effect! keep_the_same { target_user.reload.name }
        end

        if password_changed
          req.effect! change { target_user.reload.valid_password?(expected_new_password) }.to(true)
        end

        if super_admin_changed
          req.effect! change { target_user.reload.super_admin? }.to(true)
        else
          req.effect! keep_the_same { target_user.reload.super_admin? }
        end
      end
    end
  end

  shared_examples_for "an unauthorized mutation" do
    it "is not authorized" do
      expect_request! do |req|
        req.effect! execute_safely

        req.unauthorized!

        req.data! empty_mutation_shape
      end
    end
  end

  shared_examples_for "a user who can change roles" do
    where(:case_name, :changing_admin, :changing_super_admin, :expected_kind) do
      [
        ["changing admin", true, false, "ADMIN"],
        ["changing superAdmin", false, true, "SUPER_ADMIN"],
        ["changing both roles", true, true, "SUPER_ADMIN"],
      ]
    end

    let_mutation_input!(:admin) { changing_admin }
    let_mutation_input!(:super_admin) { changing_super_admin }

    with_them do
      context "when changing another user's roles" do
        include_examples "a successful update"
      end

      context "when changing their own roles" do
        let_mutation_input!(:admin) { changing_admin != current_user.admin? }
        let_mutation_input!(:super_admin) { changing_super_admin != current_user.super_admin? }

        let(:target_user) { current_user }

        include_examples "an unauthorized mutation"
      end
    end
  end

  shared_examples_for "a user who cannot change roles" do
    where(:case_name, :changing_admin, :changing_super_admin) do
      [
        ["changing admin", true, false],
        ["changing superAdmin", false, true],
        ["changing both roles", true, true],
      ]
    end

    let_mutation_input!(:admin) { changing_admin }
    let_mutation_input!(:super_admin) { changing_super_admin }

    with_them do
      context "when changing another user's roles" do
        include_examples "an unauthorized mutation"
      end

      context "when changing their own roles" do
        let_mutation_input!(:admin) { changing_admin != current_user.admin? }
        let_mutation_input!(:super_admin) { changing_super_admin != current_user.super_admin? }

        let(:target_user) { current_user }

        include_examples "an unauthorized mutation"
      end
    end
  end

  shared_examples_for "a user who can change emails" do
    let_mutation_input!(:email) { "changed@example.com" }

    let(:email_changed) { true }

    let(:expected_unconfirmed_email) { "changed@example.com" }

    include_examples "a successful update"
  end

  shared_examples_for "a user who can change names" do
    let_mutation_input!(:name) { "Changed Name" }

    let(:expected_name) { name }

    let(:name_changed) { true }

    include_examples "a successful update"
  end

  shared_examples_for "a user who can change passwords" do
    let_mutation_input!(:password) { "a-new-long-password" }
    let_mutation_input!(:password_confirmation) { "a-new-long-password" }

    let(:expected_new_password) { password }

    let(:password_changed) { true }

    include_examples "a successful update"

    context "when changing their own" do
      let_mutation_input!(:super_admin) { current_user.super_admin }
      let_mutation_input!(:admin) { current_user.admin }

      let(:target_user) { current_user }

      include_examples "a successful update"
    end

    context "without a confirmation" do
      clear_mutation_input!(:password_confirmation)

      it "fails validation" do
        expect_request! do |req|
          req.effect! keep_the_same { target_user.reload.valid_password?(expected_new_password) }

          req.effect! keep_the_same { target_user.reload.encrypted_password }

          req.data! invalid_password_shape
        end
      end
    end
  end

  as_a_super_admin_user do
    it_behaves_like "a user who can change names"
    it_behaves_like "a user who can change roles"
    it_behaves_like "a user who can change passwords"
    it_behaves_like "a user who can change emails"
  end

  as_an_admin_user do
    it_behaves_like "a user who can change names"
    it_behaves_like "a user who cannot change roles"
    it_behaves_like "a user who can change passwords"
    it_behaves_like "a user who can change emails"
  end

  context "as the user themselves" do
    let(:current_user) { target_user }

    include_examples "an unauthorized mutation"
  end

  as_an_anonymous_user do
    include_examples "an unauthorized mutation"
  end
end
