class ApplicationController < ActionController::Base
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
 helper_method :current_user, :user_signed_in? # Torna estes métodos acessíveis nas views

  def authenticate_user!
    redirect_to new_user_session_path unless user_signed_in?
  end

  def user_signed_in?
    session[:user_id].present? 
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
end
