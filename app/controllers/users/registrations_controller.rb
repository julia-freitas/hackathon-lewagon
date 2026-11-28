# Pessoa 3 - cadastro e Minha conta
module Users
  class RegistrationsController < Devise::RegistrationsController
    protected

    # Depois do cadastro vai para o Início com welcome=1: a Pessoa 6 usa isso para pedir a permissão de notificação
    def after_sign_up_path_for(_resource)
      root_path(welcome: 1)
    end

    def after_update_path_for(_resource)
      profile_path
    end
  end
end
