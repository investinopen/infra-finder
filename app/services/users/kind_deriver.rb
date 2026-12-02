# frozen_string_literal: true

module Users
  # @see Users::DeriveKind
  class KindDeriver < Support::HookBased::Actor
    include Dry::Initializer[undefined: false].define -> do
      param :user, Types::Authenticated

      option :admin, Types::Bool, default: proc { user.admin }

      option :has_provider_editor_assignments, Types::Bool, default: proc { user.has_provider_editor_assignments? }

      option :super_admin, Types::Bool, default: proc { user.super_admin }
    end

    standard_execution!

    alias admin? admin

    alias has_provider_editor_assignments? has_provider_editor_assignments

    alias super_admin? super_admin

    # @return [Users::Types::Kind]
    attr_reader :kind

    # @return [Dry::Monads::Success(Users::Types::Kind)]
    def call
      run_callbacks :execute do
        yield perform!
      end

      Success kind
    end

    wrapped_hook! def perform
      @kind = derive

      super
    end

    private

    def derive
      if super_admin?
        "super_admin"
      elsif admin?
        "admin"
      elsif has_provider_editor_assignments?
        "editor"
      else
        "unassigned"
      end
    end
  end
end
