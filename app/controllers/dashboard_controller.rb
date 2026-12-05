class DashboardController < ApplicationController
  include DashboardWorkspace
  def index
    prepare_workspace
  end
end
