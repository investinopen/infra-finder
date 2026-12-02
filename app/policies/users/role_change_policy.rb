# frozen_string_literal: true

module Users
  # @see Users::RoleChange
  class RoleChangePolicy < ApplicationPolicy
    pre_check :skip_when_unchanged!

    def apply? = allowed_to?(:manage_roles?, record.user)

    private

    # @return [void]
    def skip_when_unchanged!
      allow! unless record.changed?
    end
  end
end
