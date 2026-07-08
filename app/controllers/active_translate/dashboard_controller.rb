module ActiveTranslate
  class DashboardController < ApplicationController
    def index
      @entries = Entry.all
    end
  end
end
