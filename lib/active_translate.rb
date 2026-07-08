require "active_translate/version"
require "active_translate/engine"
require "active_translate/configuration"
require "active_translate/ai_adapter"
require "active_translate/ai_adapters/openai"

module ActiveTranslate
  @snapshot = {}

  def self.load_snapshot(data)
    @snapshot = data.with_indifferent_access
  end

  def self.lookup(key, locale)
    @snapshot.dig(locale, key)
  end

  def self.production_mode?
    !Rails.env.development? && @snapshot.any?
  end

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
