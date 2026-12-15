# frozen_string_literal: true

# The default solution "card" component, used for rendering {Solution}s
# on the /solutions list.
class SolutionComponent < ApplicationComponent
  include AcceptsSolution

  # Whether the card offers to add the solution to the session's {Comparison}.
  #
  # @return [Boolean]
  attr_reader :comparable

  alias comparable? comparable

  # @return [Comparison, nil]
  attr_reader :comparison

  # @return [ActionView::PartialIteration]
  attr_reader :iteration

  # @return [Solution]
  attr_reader :solution

  # @param [Solution] solution
  # @param [Comparison, nil] comparison
  # @param [Boolean] comparable the toggle relies on the frames of the /solutions list
  # @param [ActionView::PartialIteration] solution_iteration a magic value populated
  #   by the parent component's `with_collection` call.
  def initialize(solution:, comparison: nil, comparable: true, solution_iteration: ActionView::PartialIteration.new(1))
    @solution = solution
    @comparison = comparison
    @comparable = comparable
    @iteration = solution_iteration
  end

  # @param [Solutions::Types::Implementation] name
  # @return [String]
  def render_implementation(name)
    render ImplementationComponent.new(solution:, name:)
  end

  def render_location
    render SolutionLocationComponent.new(solution:)
  end

  def render_category_badges
    render SolutionCategoryBadgesComponent.new(solution:, is_small: true)
  end
end
