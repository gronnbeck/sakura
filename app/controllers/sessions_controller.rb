class SessionsController < ApplicationController
  allow_unauthenticated_access only: %i[new create show]

  def new
    if params[:sent]
      render Views::Sessions::Create.new
    else
      render Views::Sessions::New.new
    end
  end

  def create
    user = User.find_or_create_by!(email_address: params[:email_address])
    MagicLinkMailer.login_link(user).deliver_later
    redirect_to new_session_path(sent: true)
  end

  def show
    user = User.find_by_token_for(:magic_link, params[:token])

    if user
      start_session(user)
      redirect_to root_path, notice: "Signed in successfully."
    else
      redirect_to new_session_path, alert: "Invalid or expired link."
    end
  end

  def destroy
    terminate_session
    redirect_to root_path, notice: "Signed out."
  end
end
