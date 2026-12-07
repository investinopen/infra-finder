# frozen_string_literal: true

module Admin
  class SolutionIntakesController < Admin::AbstractController
    def show
      redirect_to admin_routes.intake_url(params[:id]), allow_other_host: true
    end
  end
end
