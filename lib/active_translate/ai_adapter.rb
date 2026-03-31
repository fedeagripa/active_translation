module ActiveTranslate
  class AiAdapter
    def self.translate(text, context:, target_locale: I18n.locale)
      # In a real scenario, you'd use a gem like 'ruby-openai'
      # Here is the conceptual prompt logic:
      # "Translate '#{text}' for a Rails UI. Context: found in #{context}. 
      # If this is code/ID, return 'SKIP'."
      
      # Mocking the AI response for now:
      "[AI Draft] #{text}" 
    end
  end
end