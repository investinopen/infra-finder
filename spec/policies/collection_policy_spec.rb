# frozen_string_literal: true

RSpec.describe CollectionPolicy, type: :policy do
  include_context "a standard policy"

  let_it_be(:collection, refind: true) { FactoryBot.create :collection }

  let(:record) { collection }

  %i[index? show? new? create? edit? update? destroy?].each do |rule|
    describe_rule rule do
      it_behaves_like "a privileged permission"
    end
  end

  describe "relation scope" do
    let(:record) { nil }

    let(:scope) { policy.apply_scope(Collection.all, type: :active_record_relation) }

    context "as a super admin" do
      let(:user) { super_admin }

      it_behaves_like "a full access scope"
    end

    context "as an admin" do
      let(:user) { admin }

      it_behaves_like "a full access scope"
    end

    context "as an editor" do
      let(:user) { editor }

      it_behaves_like "a no access scope"
    end

    context "as an anonymous user" do
      let(:user) { nil }

      it_behaves_like "a no access scope"
    end
  end
end
