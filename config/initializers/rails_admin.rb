RailsAdmin.config do |config|
  config.asset_source = :importmap

  config.authenticate_with do
    warden.authenticate!(scope: :user)
  end

  config.current_user_method(&:current_user)

  config.authorize_with do
    redirect_to main_app.new_user_session_path unless _current_user&.is_admin?
  end
end
