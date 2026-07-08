module ActiveTranslate
  module AiAdapters
    class Openai
      def self.translate(text, context:, target_locale: I18n.locale)
        client = OpenAI::Client.new(access_token: ENV["OPENAI_API_KEY"] || "")
        prompt = build_prompt(text, context, target_locale)

        response = client.chat(
          parameters: {
            model: ActiveTranslate.config.ai_model,
            messages: [
              { role: "system", content: "You are a Rails I18n translation assistant." },
              { role: "user", content: prompt }
            ]
          }
        )

        result = response.dig("choices", 0, "message", "content")&.strip
        result == "SKIP" ? "SKIP" : (result.presence || text)
      rescue OpenAI::Error => e
        Rails.logger.error("[ActiveTranslate] OpenAI error: #{e.message}")
        text
      end

      def self.build_prompt(text, context, target_locale)
        <<~PROMPT
          Translate the following text for a Rails user interface into #{target_locale}.
          Context: this text appears in #{context.presence || "a view"}.
          If the text appears to be code, a unique identifier, or CSS class, respond with exactly "SKIP".
          Only respond with the translated text, nothing else.

          Text: "#{text}"
        PROMPT
      end
    end
  end
end
