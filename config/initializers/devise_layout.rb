# Use a minimal HTML layout for all Devise views (sign-in, sign-up, password reset)
# so they don't try to mount the React SPA.
Rails.application.config.to_prepare do
  Devise::SessionsController.layout 'devise'
  Devise::RegistrationsController.layout 'devise'
  Devise::PasswordsController.layout 'devise'
  Devise::ConfirmationsController.layout 'devise'
  Devise::UnlocksController.layout 'devise'
end
