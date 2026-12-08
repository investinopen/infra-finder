# frozen_string_literal: true

module Mutations
  module Contracts
    # @see Mutations::CommentUpdate
    # @see Mutations::Implementations::CommentUpdate
    class CommentUpdate < VOGMutations::Contract
      json do
        required(:comment).value(:comment)
        required(:body).filled(:string)
      end
    end
  end
end
