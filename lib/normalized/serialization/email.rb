# frozen_string_literal: true

module Normalized
  module Serialization
    class Email < ::Lutaml::Model::Type::String
      include Wrapped

      wraps! :email
    end
  end
end
