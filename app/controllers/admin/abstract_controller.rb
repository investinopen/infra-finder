# frozen_string_literal: true

module Admin
  # @abstract
  class AbstractController < ApplicationController
    before_action :authenticate_admin_or_editor!

    private

    def admin_routes = InfraFinder::Container["admin.routes"]

    # @return [void]
    def authenticate_admin_or_editor!
      authenticate_user!

      access_denied unless current_user&.backend_access?
    end
  end
end
