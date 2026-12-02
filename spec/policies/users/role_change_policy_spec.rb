# frozen_string_literal: true

RSpec.describe Users::RoleChangePolicy, type: :policy do
  include_context "a standard policy"

  let_it_be(:test_user) { FactoryBot.create :user }

  let(:target_user) { test_user }

  let(:new_admin) { false }
  let(:new_super_admin) { false }

  let(:role_change_args) do
    {
      user: target_user,
      admin: new_admin,
      super_admin: new_super_admin
    }
  end

  let(:record) { Users::RoleChange.new(**role_change_args) }

  describe_rule :apply? do
    where(:case_name, :new_admin, :new_super_admin, :restricted) do
      [
        ["changing to admin", true, false, true],
        ["changing to super admin", false, true, true],
        ["changing to admin and super admin", true, true, true],
        ["not changing roles", false, false, false]
      ]
    end

    with_them do
      if params[:restricted]
        it_behaves_like "a super admin permission"
      else
        it_behaves_like "a full-access permission"
      end
    end

    failed "when the super admin is updating their own roles" do
      let(:user) { super_admin }
      let(:target_user) { super_admin }
      let(:new_admin) { false }
      let(:new_super_admin) { false }
    end
  end
end
