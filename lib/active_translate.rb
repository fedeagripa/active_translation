require "active_translate/version"
require "active_translate/engine"
require "active_translate/configuration"

module ActiveTranslate
  class << self
    attr_accessor :configuration

    def configure
      self.configuration ||= Configuration.new
      yield(configuration)
    end

    def config
      self.configuration ||= Configuration.new
    end
  end
end
