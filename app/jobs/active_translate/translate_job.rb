module ActiveTranslate
  class TranslateJob < ApplicationJob
    queue_as :default

    def perform(entry_id)
      entry = Entry.find(entry_id)
      return if entry.verified? || entry.ignored?

      translation = AiAdapter.translate(
        entry.original_text, 
        context: entry.context_path,
        target_locale: entry.locale # This is now validated against config
      )
      
      if translation == "SKIP"
        entry.update(ignored: true)
      else
        entry.update(translated_text: translation)
        # Broadcast the change back to the <at-t> tag
        entry.broadcast_translation
      end
    end
  end
end
