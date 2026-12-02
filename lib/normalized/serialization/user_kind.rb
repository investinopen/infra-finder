# frozen_string_literal: true

module Normalized
  module Serialization
    class UserKind < ::Lutaml::Model::Type::String
      include Wrapped

      wraps! :user_kind
    end
  end
end
