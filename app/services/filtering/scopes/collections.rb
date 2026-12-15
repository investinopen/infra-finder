# frozen_string_literal: true

module Filtering
  module Scopes
    # The filtering scope implementation for {Collection}.
    class Collections < Filtering::FilterScope[Collection]
      has_name_search!

      timestamps!
    end
  end
end
