class DashboardController < ApplicationController
  
  before_action :authenticate_user!
  layout "sidebar"


  def index
  end
end
