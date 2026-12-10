# frozen_string_literal: true

class SubmissionsGenerator < Rails::Generators::Base
  source_root File.expand_path("templates", __dir__)

  def generate_submittables!
    %w[draft intake].each do |submittable|
      Rails::Generators.invoke("submittable", [submittable])
    end
  end
end
