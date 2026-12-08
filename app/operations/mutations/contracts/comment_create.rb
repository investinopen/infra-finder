# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::CommentCreate
    # @see Mutations::Implementations::CommentCreate
    class CommentCreate < VOGMutations::Contract
      json do
        required(:commentable).value(:any)
        optional(:property_name).maybe(:string)
        optional(:property_reference).maybe(:property_reference)
        required(:body).filled(:string)
      end

      rule(:property_name) do
        next if value.blank?
      end
    end
  end
end
