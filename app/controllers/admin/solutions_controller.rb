# frozen_string_literal: true

module Admin
  class SolutionsController < Admin::AbstractController
    def show
      redirect_to admin_routes.solution_url(params[:id]), allow_other_host: true
    end
  end
end
