# frozen_string_literal: true

module Users
  # @see ::Types::UserRoleChangeType
  # @see Users::RoleChangePolicy
  class RoleChange
    include Support::CallsCommonOperation
    include Support::Typing

    include Dry::Core::Equalizer.new(:user_id)

    include Dry::Initializer[undefined: false].define -> do
      option :user, Types::Authenticated

      option :admin, Types::Bool, as: :new_admin, default: proc { user.admin }

      option :super_admin, Types::Bool, as: :new_super_admin, default: proc { user.super_admin }
    end

    delegate :id, to: :user, prefix: true

    # @return [Boolean]
    attr_reader :changed

    alias changed? changed

    # @return [Diffs::Kinds::Bool]
    attr_reader :admin

    delegate :changed?, to: :admin, prefix: true

    # @return [Diffs::Kinds::UserKind]
    attr_reader :kind

    # @return [Diffs::Kinds::Bool]
    attr_reader :super_admin

    delegate :changed?, to: :super_admin, prefix: true

    def initialize(...)
      super

      @admin = Diffs.boolean(user.admin, new_admin)

      @super_admin = Diffs.boolean(user.super_admin, new_super_admin)

      new_kind = call_operation!("users.derive_kind", user, admin: new_admin, super_admin: new_super_admin)

      @kind = Diffs.user_kind(user.kind, new_kind)

      @changed = admin_changed? || super_admin_changed?
    end

    class << self
      def policy_class = Users::RoleChangePolicy
    end
  end
end
