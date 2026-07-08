require "rails_helper"

RSpec.describe "Translation flow" do
  it "captures, persists, and translates a string end-to-end" do
    text = "Welcome to our app"
    key = ActiveTranslate::Entry.generate_key_for(text)
    locale = "es"

    # 1. Capture — create an entry like the Stimulus controller would
    entry = ActiveTranslate::Entry.find_or_create_by!(key: key, locale: locale) do |e|
      e.original_text = text
      e.context_path = "app/views/welcome/index.html.erb"
    end

    expect(entry).to be_persisted
    expect(entry.original_text).to eq(text)
    expect(entry.locale).to eq(locale)
    expect(entry.key).to eq(key)
    expect(entry.translated_text).to be_nil
    expect(entry).not_to be_verified
    expect(entry).not_to be_ignored

    # 2. Pending scope includes unverified + non-ignored entries
    expect(ActiveTranslate::Entry.pending).to include(entry)

    # 3. Translate — run the job with a stubbed AI response
    stub_adapter = Class.new do
      def self.translate(text, context:, target_locale:)
        "[Test] #{text}"
      end
    end

    allow(ActiveTranslate.config).to receive(:ai_adapter_class)
      .and_return(stub_adapter)

    # Stub Turbo broadcast — requires a running ActionCable server
    allow_any_instance_of(ActiveTranslate::Entry).to receive(:broadcast_to_browser)

    ActiveTranslate::TranslateJob.perform_now(entry.id)
    entry.reload

    expect(entry.translated_text).to eq("[Test] Welcome to our app")
    expect(entry).not_to be_verified
    expect(entry).not_to be_ignored

    # 4. Verify — mark as human-approved
    entry.update(verified: true)
    expect(entry).to be_verified
    expect(ActiveTranslate::Entry.pending).not_to include(entry)
  end
end
