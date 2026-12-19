class RegistrationsController < ApplicationController
  def create
    user = User.new(registration_params)

    if user.save
      reset_session
      session[:user_id] = user.id
      redirect_to dashboard_path, notice: "Cadastro realizado com sucesso!"
    else
      redirect_to root_path, alert: user.errors.full_messages.to_sentence
    end
  end

  private

  def registration_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end