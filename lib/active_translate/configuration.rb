module ActiveTranslate
  class Configuration
    attr_accessor :supported_locales, :native_locale, :ai_model

    def initialize
      @supported_locales = [ :en ] # Default to English
      @native_locale = :en
      @ai_model = "gpt-4o"
    end
  end
end
