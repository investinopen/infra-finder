# frozen_string_literal: true

module Normalized
  module Serialization
    class Money < ::Lutaml::Model::Type::Value
      include Wrapped

      wraps! :money
    end
  end
end
