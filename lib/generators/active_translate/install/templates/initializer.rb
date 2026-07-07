ActiveTranslate.configure do |config|
  # List of locales the app should support (e.g., :en, :es, :fr, :ja)
  config.supported_locales = [ :en ]

  # The source locale used for authoring content
  config.native_locale = :en

  # The AI model used for auto-translation
  config.ai_model = "gpt-4o"
end
