# frozen_string_literal: true

module Discussions
  # Types related to {Discussion}s and their associated models.
  module Types
    extend Support::Typespace

    Comment = ModelInstance("Comment")

    Discussion = ModelInstance("Discussion")

    PropertyReference = ModelInstance("PropertyReference")
  end
end
