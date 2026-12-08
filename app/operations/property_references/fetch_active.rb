# frozen_string_literal: true

module PropertyReferences
  # @see PropertyReferences::ActiveFetcher
  class FetchActive < Support::SimpleServiceOperation
    service_klass PropertyReferences::ActiveFetcher
  end
end
