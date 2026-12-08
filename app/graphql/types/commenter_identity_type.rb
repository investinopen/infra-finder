# frozen_string_literal: true

module Types
  class CommenterIdentityType < Types::BaseEnum
    description <<~TEXT
    A role enum describing who made a comment,
    stored for posterity.
    TEXT

    value "SUPER_ADMIN", value: "super_admin" do
      description <<~TEXT
      A super admin user made the comment.
      TEXT
    end

    value "ADMIN", value: "admin" do
      description <<~TEXT
      An admin user made the comment.
      TEXT
    end

    value "EDITOR", value: "editor" do
      description <<~TEXT
      An editor user made the comment.
      TEXT
    end

    value "UNKNOWN", value: "unknown" do
      description <<~TEXT
      The identity of the commenter is unknown / deleted.
      TEXT
    end
  end
end
