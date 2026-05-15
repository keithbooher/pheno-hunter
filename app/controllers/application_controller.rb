class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  before_action :serve_spa_shell_for_html

  private

  # If a non-SPA controller (resources) is hit with an HTML request,
  # serve the React shell so the SPA can take over client-side routing.
  # JSON / XHR / API requests fall through to the normal controller action.
  def serve_spa_shell_for_html
    return if is_a?(PagesController) || is_a?(Devise::SessionsController) ||
              is_a?(Devise::RegistrationsController) || is_a?(Devise::PasswordsController)
    return unless request.format.html? && !request.xhr?
    render layout: 'application', html: ''.html_safe
  end
end
