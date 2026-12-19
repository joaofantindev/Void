class SessionsController < ApplicationController
  def create
    user = User.find_by(email: params[:email].to_s.strip.downcase)

    if user&.authenticate(params[:password])
      reset_session
      session[:user_id] = user.id
      redirect_to dashboard_path, notice: "Login realizado com sucesso."
    else
      redirect_to root_path, alert: "E-mail ou senha inválidos."
    end
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "Você saiu da sua conta."
  end
end
