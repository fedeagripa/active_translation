# Changelog

## [0.1.1] - 2026-07-07

### Fixed
- CSRF bypass scoped to `create` only — patch, verify, ignore now require authenticity token
- Removed duplicate `translate_via_ai!` method from Entry model — `TranslateJob` is the single translation path
- Inline `style="display:none"` removed from `_text_node.html.erb` controls (was overriding CSS hover)

### Added
- Real OpenAI integration via `AiAdapters::Openai` — wired with context-aware prompts, configurable `ai_adapter_class`
- `ruby-openai` runtime dependency
- `ai_adapter_class` config option for pluggable AI adapters
- Integration test covering capture → persist → translate → verify flow
- Install generator with initializer template, route mounting, and importmap pins
- JS entry point (`application.js`) with inlined Stimulus controllers
- Asset pipeline configuration (manifest, importmap path, asset paths)
- Runtime dependencies: `stimulus-rails`, `turbo-rails`, `importmap-rails`
- `DashboardController` for the admin root route
- `pending` scope on `Entry`
- `CHANGELOG.md`

### Removed
- Duplicate `MIT-LICENSE` file (kept `LICENSE`)

## [0.1.0] - 2026-03-30

### Added
- Initial release of ActiveTranslate
- Capture → Translate → Refine → Freeze loop architecture
- Runtime ERB Template Handler for auto-extracting UI strings
- Context-aware AI translation via background jobs (AiAdapter)
- Turbo Streams live broadcast of translations
- Visual Heatmap inspector with color-coded overlay states
- Inline Turbo Frame editing for translation refinement
- O(1) memory-mapped hash snapshot for zero-DB production
- Stimulus controllers for client-side string registration and heatmap
- Rake task for freezing DB entries into production cache
