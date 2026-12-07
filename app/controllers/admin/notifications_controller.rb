# frozen_string_literal: true

module Admin
  class NotificationsController < Admin::AbstractController
    def index
      redirect_to admin_routes.notifications_url, allow_other_host: true
    end
  end
end
