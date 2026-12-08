# frozen_string_literal: true

RSpec.describe "Query.discussionSummaries", type: :request, graphql: true do
  let_it_be(:provider, refind: true) { editor_user.assigned_providers.first! }

  let_it_be(:solution, refind: true) { FactoryBot.create(:solution, provider:) }

  let_it_be(:active_property_reference, refind: true) { SolutionProperty.find("name").reference }

  let_it_be(:orphaned_property_reference, refind: true) { FactoryBot.create :property_reference }

  let_it_be(:other_provider, refind: true) { FactoryBot.create(:provider) }

  let_it_be(:other_solution, refind: true) { FactoryBot.create(:solution, provider: other_provider) }

  let_it_be(:editor_comment, refind: true) do
    Timecop.freeze(5.days.ago) do
      FactoryBot.create(:comment, commentable: solution, user: editor_user)
    end
  end

  let_it_be(:main_discussion, refind: true) do
    editor_comment.discussion
  end

  let_it_be(:active_property_discussion, refind: true) do
    Timecop.freeze(4.days.ago) do
      solution.fetch_discussion!(property_reference: active_property_reference)
    end
  end

  let_it_be(:orphaned_property_discussion, refind: true) do
    Timecop.freeze(2.days.ago) do
      solution.fetch_discussion!(property_reference: orphaned_property_reference).tap(&:resolve!)
    end
  end

  let_it_be(:other_discussion, refind: true) do
    Timecop.freeze(1.day.ago) do
      other_solution.fetch_discussion!.tap do |disc|
        disc.resolve!

        disc.reopen!
      end
    end
  end

  context "when ordering" do
    let(:query) do
      <<~GRAPHQL
      query getDiscussionSummaryCollection($order: DiscussionSummaryOrder) {
        discussionSummaries(order: $order) {
          edges {
            node {
              id
              slug

              state
              target

              commentsCount
              generalCommentsCount
              propertyCommentsCount
              activeDiscussionsCount
              pendingDiscussionsCount
              resolvedDiscussionsCount
              reopenedDiscussionsCount
              lastCommentedAt
              lastResolvedAt
              lastReopenedAt

              commentable {
                __typename

                ... on Node {
                  id
                }
              }

              canUpdate {
                ... AuthorizationResultFragment
              }

              canDestroy {
                ... AuthorizationResultFragment
              }
            }
          }

          pageInfo {
            totalCount
            totalUnfilteredCount
          }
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
      GRAPHQL
    end

    let(:can_update) { false }
    let(:can_destroy) { false }

    let(:expected_shape) do
      gql.query do |q|
        q.prop :discussion_summaries do |c|
          c.array :edges do |edges|
            sorted_records.each do |r|
              edges.item do |edge|
                edge.prop :node do |n|
                  n[:id] = r.to_encoded_id
                  n[:slug] = r.system_slug
                  n[:state] = r.state.upcase
                  n[:target] = r.target.upcase

                  n[:comments_count] = r.comments_count
                  n[:general_comments_count] = r.general_comments_count
                  n[:property_comments_count] = r.property_comments_count
                  n[:active_discussions_count] = r.active_discussions_count
                  n[:pending_discussions_count] = r.pending_discussions_count
                  n[:resolved_discussions_count] = r.resolved_discussions_count
                  n[:reopened_discussions_count] = r.reopened_discussions_count
                  n[:last_commented_at] = r.last_commented_at&.iso8601
                  n[:last_resolved_at] = r.last_resolved_at&.iso8601
                  n[:last_reopened_at] = r.last_reopened_at&.iso8601

                  n.auth_results(can_update:, can_destroy:)
                end
              end
            end
          end

          c.prop :page_info do |pi|
            pi[:total_count] = sorted_records.size
            pi[:total_unfiltered_count] = sorted_records.size
          end
        end
      end
    end

    let(:graphql_variables) do
      { order:, }
    end

    let(:order) { "RECENT" }

    let(:records) do
      ActionPolicy.lookup(DiscussionSummary).new(user: current_user).apply_scope(DiscussionSummary.all, type: :active_record_relation)
    end

    let(:sorted_records) { order_records(records, order:) }

    def create_record(_at:, **attrs)
      Timecop.freeze _at do
        FactoryBot.create(:discussion_summary, **attrs)
      end
    end

    def order_records(records, order: "RECENT")
      records.sort_by do |record|
        defaults = [
          Put.enum(record.state, order: %w[active resolved inactive]),
          Put.asc(record.last_commented_at),
          Put.desc(record.updated_at),
        ]

        case order
        in "DEFAULT"
          [
            *defaults,
          ]
        in "LAST_COMMENTED"
          [
            Put.nils_last(record.last_commented_at),
            Put.desc(record.last_commented_at),
            *defaults,
          ]
        in "LAST_REOPENED"
          [
            Put.nils_last(record.last_reopened_at),
            Put.desc(record.last_reopened_at),
            *defaults,
          ]
        in "LAST_RESOLVED"
          [
            Put.nils_last(record.last_resolved_at),
            Put.desc(record.last_resolved_at),
            *defaults,
          ]
        in "OLDEST"
          [
            Put.asc(record.created_at),
          ]
        in "OLDEST_UPDATES"
          [
            Put.asc(record.updated_at),
          ]
        in "RECENT_UPDATES"
          [
            Put.desc(record.updated_at),
          ]
        else
          # RECENT
          [
            Put.desc(record.created_at),
          ]
        end
      end
    end

    shared_examples_for "a properly-ordered collection" do
      it "retrieves everything in the right order" do
        expect_request! do |req|
          req.data! expected_shape
        end
      end
    end

    shared_examples_for "ordering by each option" do
      context "when ordering DEFAULT" do
        let(:order) { "DEFAULT" }

        include_examples "a properly-ordered collection"
      end

      context "when ordering RECENT" do
        let(:order) { "RECENT" }

        include_examples "a properly-ordered collection"
      end

      context "when ordering OLDEST" do
        let(:order) { "OLDEST" }

        include_examples "a properly-ordered collection"
      end
    end

    as_a_super_admin_user do
      let(:can_update) { false }
      let(:can_destroy) { false }

      include_examples "ordering by each option"
    end

    as_an_admin_user do
      let(:can_update) { false }
      let(:can_destroy) { false }

      include_examples "ordering by each option"
    end

    as_an_editor_user do
      let(:can_update) { false }
      let(:can_destroy) { false }

      include_examples "ordering by each option"
    end

    as_an_anonymous_user do
      let(:can_update) { false }
      let(:can_destroy) { false }

      let(:sorted_records) { [] }

      include_examples "ordering by each option"
    end
  end
end
