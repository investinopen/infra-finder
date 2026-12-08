# frozen_string_literal: true

RSpec.describe DiscussionPolicy, type: :policy do
  subject { described_class.new(identity, discussion) }

  let_it_be(:discussion) { FactoryBot.create :discussion }
  let_it_be(:identity) { FactoryBot.create :user }
end
