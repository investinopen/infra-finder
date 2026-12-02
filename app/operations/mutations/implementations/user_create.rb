# frozen_string_literal: true

module Mutations
  module Implementations
    # @see Mutations::UserCreate
    class UserCreate < VOGMutations::Implementation
      use_contract! :user_create
      use_contract! :mutate_user

      authorizes! :user, with: :create?
      authorizes! :role_change, with: :apply?

      # @param [User] user
      # @param [Users::RoleChange] role_change
      # @param [{ Symbol => Object }] attrs
      # @return [void]
      def call(user:, role_change:, **attrs)
        assign_attributes!(user, **attrs)

        persist_model! user, attach_to: :user

        attach! :role_change, role_change
      end

      before_prepare def initialize_user!
        args[:user] = User.new
        args[:role_change] = Users::RoleChange.new(**args)
      end
    end
  end
end
