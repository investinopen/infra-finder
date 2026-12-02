# frozen_string_literal: true

module Normalized
  module Serialization
    module Wrapped
      extend ActiveSupport::Concern

      include Normalized::Serialization::DryTyped
      include Normalized::WrapsType

      module ClassMethods
        def after_type_configuration!
          super

          casts_with_dry_type!
        end
      end
    end
  end
end
