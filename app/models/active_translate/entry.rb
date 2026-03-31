module ActiveTranslate
  class Entry < ApplicationRecord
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
        partial: "active_translate/nodes/text",
        locals: { entry: self }
      )
    end
  end
end
