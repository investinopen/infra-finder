# frozen_string_literal: true

module Normalized
  module Serialization
    class Int < ::Lutaml::Model::Type::Value
      include Wrapped

      wraps! :int
    end
  end
end
