# frozen_string_literal: true

module PropertyReferences
  # @see PropertyReferences::AllChecker
  class CheckAll < Support::SimpleServiceOperation
    service_klass PropertyReferences::AllChecker
  end
end
