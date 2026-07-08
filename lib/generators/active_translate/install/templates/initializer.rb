ActiveTranslate.configure do |config|
  # List of locales the app should support (e.g., :en, :es, :fr, :ja)
  config.supported_locales = [ :en ]

  # The source locale used for authoring content
  config.native_locale = :en

  # The AI model used for auto-translation
  config.ai_model = "gpt-4o"

  # Adapter class for AI translation (default: ActiveTranslate::AiAdapters::Openai)
  # Set ENV["OPENAI_API_KEY"] to use OpenAI. Swap to a custom adapter here.
  # config.ai_adapter_class = ActiveTranslate::AiAdapters::Openai
end
