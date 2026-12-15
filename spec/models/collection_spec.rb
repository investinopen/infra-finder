# frozen_string_literal: true

RSpec.describe Collection, type: :model do
  let_it_be(:collection, refind: true) { FactoryBot.create :collection, name: "Open Repositories" }
  let_it_be(:solution, refind: true) { FactoryBot.create :solution }
  let_it_be(:other_solution, refind: true) { FactoryBot.create :solution }

  it "takes its slug from its name" do
    expect(collection.slug).to eq "open-repositories"
  end

  it "requires a name of no more than 200 characters" do
    expect(described_class.new(name: " ")).to be_invalid
    expect(described_class.new(name: "a" * 201)).to be_invalid
    expect(described_class.new(name: "a" * 200)).to be_valid
  end

  it "starts unpublished and records when it is published" do
    expect(collection).to be_unpublished

    expect { collection.published! }.to change(collection, :published_at).from(nil).to(a_kind_of(Time))
    expect { collection.unpublished! }.to change(collection, :published_at).to(nil)
  end

  describe "#add_solutions!" do
    it "adds the solutions and keeps count" do
      expect { collection.add_solutions!([solution, other_solution]) }
        .to change { collection.reload.solutions_count }.from(0).to(2)

      expect(collection.solutions).to contain_exactly(solution, other_solution)
    end

    it "leaves solutions that are already there" do
      collection.add_solutions!([solution])

      expect { collection.add_solutions!([solution, other_solution]) }.to change(CollectionItem, :count).by(1)
    end
  end

  describe "#remove_solutions!" do
    before { collection.add_solutions!([solution]) }

    it "removes the solution from the collection only" do
      expect { collection.remove_solutions!([solution, other_solution]) }
        .to change { collection.reload.solutions_count }.from(1).to(0)
        .and keep_the_same(Solution, :count)
    end
  end

  it "forgets a solution that is destroyed" do
    collection.add_solutions!([solution])

    expect { solution.destroy! }.to change { collection.reload.solutions_count }.from(1).to(0)
  end

  it "leaves its solutions when it is destroyed" do
    collection.add_solutions!([solution])

    expect { collection.destroy! }.to change(CollectionItem, :count).by(-1).and keep_the_same(Solution, :count)
  end
end
