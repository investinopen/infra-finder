# frozen_string_literal: true

module Diffs
  module Kinds
    # @see ::Types::Diffable::EmailType
    class Email < ::Diffs::Kinds::Abstract
      wraps! :email
    end
  end
end
