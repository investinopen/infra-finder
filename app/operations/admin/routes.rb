# frozen_string_literal: true

module Admin
  # This operation provides URL mappings for the Admin SPA using Rails' routing DSL.
  #
  # It mostly allows for 1:1 mappings for controllers in the {Admin} namespace,
  # but allows us to intercept and modify them as needed.
  class Routes
    ROUTES = ActionDispatch::Routing::RouteSet.new.tap do |routes|
      routes.default_url_options.merge!(LocationsConfig.admin_spa_url_options)

      routes.draw do
        resources :intakes, only: %i[index show]
        resources :solutions, only: %i[index show]
        resources :notifications, only: %i[index]

        root to: "dashboard#index"
      end
    end

    include ROUTES.url_helpers

    # @return [Hash]
    attr_reader :default_url_options

    def initialize
      @default_url_options = LocationsConfig.admin_spa_url_options
    end
  end
end
