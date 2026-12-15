# frozen_string_literal: true

# The public page of a {Collection}: its name, description and published {Solution}s.
#
# @see CollectionsController
class CollectionComponent < ApplicationComponent
  # @return [Collection]
  attr_reader :collection

  # @return [<Solution>]
  attr_reader :solutions

  # @param [Collection] collection
  # @param [<Solution>] solutions
  def initialize(collection:, solutions:)
    @collection = collection
    @solutions = solutions
  end
end
