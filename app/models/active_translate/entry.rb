module ActiveTranslate
  class Entry < ApplicationRecord
    scope :pending, -> { where(verified: false, ignored: false) }

    def self.generate_key_for(text)
      Digest::SHA1.hexdigest(text.to_s)
    end

    def translate_via_ai!
      return if ignored? || verified?

      translation = AiAdapter.translate(original_text, context: context_path)

      if translation == "SKIP"
        update!(ignored: true)
      else
        update!(translated_text: translation)
        broadcast_to_browser
      end
    end

    def broadcast_to_browser
      Turbo::StreamsChannel.broadcast_replace_to(
        "at_#{locale}",
        target: "at_#{key}",
        partial: "active_translate/entries/text_node",
        locals: { entry: self }
      )
    end
  end
end
