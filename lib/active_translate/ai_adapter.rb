module ActiveTranslate
  class AiAdapter
    def self.translate(text, context:, target_locale: I18n.locale)
      ActiveTranslate.config.ai_adapter_class.translate(
        text,
        context: context,
        target_locale: target_locale
      )
    end
  end
end
