module ActiveTranslate
  class Configuration
    attr_accessor :supported_locales, :native_locale, :ai_model, :ai_adapter_class

    def initialize
      @supported_locales = [ :en ]
      @native_locale = :en
      @ai_model = "gpt-4o"
      @ai_adapter_class = AiAdapters::Openai
    end
  end
end
