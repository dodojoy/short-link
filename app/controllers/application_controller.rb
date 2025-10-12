class ApplicationController < ActionController::Base
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  helper_method :current_user, :user_signed_in?

  def current_user
    Current.session&.user
  end

  def user_signed_in?
    authenticated?
  end

  def redirect_if_authenticated
    if authenticated?
      redirect_to shortened_urls_path, alert: "You are already signed in."
    end
  end
end
