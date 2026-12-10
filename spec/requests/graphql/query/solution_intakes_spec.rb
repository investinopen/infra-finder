# frozen_string_literal: true

RSpec.describe "Query.solutionIntakes", type: :request, graphql: true do
  let_it_be(:query) do
    <<~GRAPHQL
    query getSolutionIntakes {
      solutionIntakes(perPage: 50) {
        nodes {
          snowflake
          currentState
        }

        pageInfo {
          totalCount
        }
      }
    }
    GRAPHQL
  end

  let_it_be(:pending_intake, refind: true) { FactoryBot.create :solution_intake }

  let_it_be(:rejected_intake, refind: true) do
    FactoryBot.create(:solution_intake).tap do |intake|
      intake.transition_to!(:in_review)
      intake.transition_to!(:rejected)
    end
  end

  let(:intakes) { [] }

  let(:full_shape) do
    gql.query do |q|
      q.prop :solution_intakes do |c|
        c.array :nodes do |nodes|
          intakes.each do |intake|
            nodes.item do |n|
              n[:snowflake] = intake.snowflake.to_s
              n[:current_state] = Types::SolutionIntakeStateType.name_for_value(intake.state)
            end
          end
        end

        c.prop :page_info do |pi|
          pi[:total_count] = intakes.size
        end
      end
    end
  end

  let(:empty_shape) do
    gql.query do |q|
      q.prop :solution_intakes do |c|
        c[:nodes] = be_blank

        c.prop :page_info do |pi|
          pi[:total_count] = 0
        end
      end
    end
  end

  shared_examples "a full set" do
    let(:intakes) do
      SolutionIntake.in_default_order.where(id: [pending_intake.id, rejected_intake.id])
    end

    it "lists the expected intakes" do
      expect_request! do |req|
        req.data! full_shape
      end
    end
  end

  shared_examples "an empty set" do
    it "returns an empty set" do
      expect_request! do |req|
        req.data! empty_shape
      end
    end
  end

  as_an_admin_user do
    it_behaves_like "a full set"
  end

  as_an_editor_user do
    it_behaves_like "an empty set"
  end

  as_an_anonymous_user do
    it_behaves_like "an empty set"
  end
end
