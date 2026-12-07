# frozen_string_literal: true

module Admin
  class DashboardsController < Admin::AbstractController
    def show
      redirect_to admin_routes.root_url, allow_other_host: true
    end
  end
end
