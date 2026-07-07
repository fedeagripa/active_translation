module ActiveTranslate
  class DashboardController < ActionController::Base
    def index
      @entries = Entry.all
    end
  end
end
