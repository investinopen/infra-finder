# frozen_string_literal: true

class AddPostLogoutRedirectUrisToOAuthApplications < ActiveRecord::Migration[8.1]
  def change
    add_column :oauth_applications, :post_logout_redirect_uris, :text
  end
end
