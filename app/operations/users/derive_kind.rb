# frozen_string_literal: true

module Users
  # @see Users::KindDeriver
  class DeriveKind < Support::SimpleServiceOperation
    service_klass Users::KindDeriver
  end
end
