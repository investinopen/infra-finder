# frozen_string_literal: true

module Diffs
  module Kinds
    # @see ::Types::Diffable::NameType
    class Name < ::Diffs::Kinds::Abstract
      wraps! :name
    end
  end
end
