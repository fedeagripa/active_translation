# ActiveTranslate
The Zero-Effort, AI-First I18n Framework for Rails.
Stop writing t('.key'). Stop managing YAML files. Stop context-switching between your code and your translations. ActiveTranslate turns your Rails application into a live, breathing, localized interface that translates itself as you build.

## The Vision: I18n as a Managed Asset
Historically, internationalization has been a bureaucratic tax on developers. You build a feature, then you have to hunt down strings, map them to keys, and wait for a translator.

ActiveTranslate flips the script:

Develop: Write raw HTML. No keys, no brackets.

Discover: The engine auto-detects UI text in your ERB.

Automate: AI translates your interface in the background.

Refine: Use a Visual Heatmap to edit translations in-situ.

Freeze: Compile everything into a high-performance binary snapshot for production.

## ✨ Key Features
1. Predictive ExtractionOur custom ERB Lexer identifies human-readable text nodes during rendering and wraps them in a "smart" <at-t> element. You don't change your code; the engine handles the detection.

2. The Visual Heatmap (In-Situ Editing)Toggle "Translate Mode" in development to see your app's localization health.🟢 Green: Verified by a human.🟠 Orange: AI-generated draft.🔴 Red: Missing/Ignored.Click any text to open a Turbo Frame editor directly on the page.

3. AI-Powered PipelineIntegrated with OpenAI and DeepL. The engine doesn't just translate words; it sends the View Context (e.g., "This is a button in the user settings header") to ensure grammatical and tonal accuracy.

4. Zero-Query ProductionIn production, ActiveTranslate disappears. It uses a Binary Snapshot (a frozen Ruby hash) to perform $O(1)$ memory lookups. No database queries, no JS overhead, just localized strings.

## Installation
Add this line to your application's Gemfile:

```ruby
gem "active_translate"
```

Run the install generator
```ruby
rails generate active_translate:install
rails db:migrate
```

And then execute:
```bash
$ bundle
```

## Configuration
Define your supported languages in config/initializers/active_translate.rb:
```ruby
ActiveTranslate.configure do |config|
  config.supported_locales = [:en, :es, :fr, :jp]
  config.native_locale = :en
  config.ai_model = "gpt-4o"
end
```

## Usage
1. Writing Views
Just write your views as standard HTML. The TemplateHandler handles the rest.

```erb
<!-- app/views/welcome/index.html.erb -->
<h1>Welcome to our app</h1>
<p>This text will be automatically captured for translation.</p>
```

The `<%= at(...) %>` wrapper is injected at render time — your source stays clean.

2. Development Mode
As you browse your app, the Stimulus Controller detects new strings and sends them to the TranslateJob. Seconds later, you'll see the English text "flip" to the target language via Turbo Streams.

3. The Heatmap
Hover over the floating AT Inspector in the corner of your screen to toggle the Heatmap. Correct AI mistakes by clicking the text and typing the fix.

4. Deploying to Production
Before deploying, "freeze" your database into a memory-mapped snapshot:
```ruby
bundle exec rake active_translate:freeze
```

## Contributing

Bug reports and pull requests are welcome at [https://github.com/fagripa/active_translate](https://github.com/fagripa/active_translate).

## License
The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
