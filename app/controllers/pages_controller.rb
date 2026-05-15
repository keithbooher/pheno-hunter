class PagesController < ApplicationController
  before_action :authenticate_user!

  def app
    render layout: 'application', html: ''.html_safe
  end
end
