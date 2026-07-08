# ActiveTranslate — AGENTS.md

## Project

Rails Engine gem (`>= 8.0.2.1`) for AI-powered I18n built on a **Capture → Translate → Refine → Freeze** loop. Replaces manual YAML i18n with clean HTML — no `t('.welcome')` keys, no sprawling locale files. The framework auto-extracts raw UI strings at render time, translates them contextually via background workers, provides an in-browser visual heatmap for human refinement, and freezes the result into a zero-DB hash snapshot for production.

## Philosophy

**Omakase I18n** — fundamentally changes Rails internationalization by replacing manual file management with a **Capture → Translate → Refine → Freeze** loop. Developers write standard, clean HTML. The framework automatically handles extraction, tracking, and language delivery behind the scenes — no `t('.welcome')` keys, no sprawling YAML files.

**Majestic Monolith** — strict environment separation ensures production performance. In development the engine is fully active (DB, background workers, live JS), while in production the database and JavaScript listeners completely disappear — replaced by a memory-mapped hash snapshot for O(1) lookups with 0ms DB overhead.

**Clean Code** — one file, one responsibility. Stimulus controllers live in their own files (`at_node_controller.js`, `at_inspector_controller.js`) and are imported by `application.js`. Never inline controller classes inside `application.js` — that breaks discoverability, testability, and diff history. If a file has a single export, use `export default`.

## Commands

| Command | Action |
|---|---|
| `bin/rubocop` | Lint (rubocop-rails-omakase style). CI runs `bin/rubocop -f github`. |
| `bundle exec rake active_translate:freeze` | Snapshot DB entries → `config/active_translate_cache.rb` |
| `rails generate active_translate:install` | Install generator (assets, initializer) |

No test command exists yet (`spec/` has only a dummy Rails app, no `spec_helper.rb` or actual tests).

## Architecture

### Discovery & Capture (Development)

- **Runtime Interception** — `lib/active_translate/template_handler.rb` acts as a runtime lexer on ERB templates. It automatically identifies raw user-facing strings within text nodes during page rendering and safely wraps them in `<%= at(…) %>` — completely invisible in source files.
- **Client-Side Registration** — `app/javascript/active_translate/at_node_controller.js` uses a Stimulus `connect` lifecycle hook to register newly discovered string tokens with the Rails backend via lightweight POST requests, enabling dynamic discovery of strings the handler captured.

### Translation Pipeline

- **Context-Aware AI** — `app/jobs/active_translate/translate_job.rb` passes strings to an LLM provider. The engine doesn't send plain text; it includes structural metadata (the view path and surrounding DOM context) to ensure grammatically and tonally accurate translations.
- **Live Broadcast** — Once translated, results stream back to the browser via **Turbo Streams** — no page refresh, no polling.
- `lib/active_translate/ai_adapter.rb` — currently **mocked** (always returns `"[AI Draft] #{text}"`); needs real integration to `ruby-openai`, DeepL, etc.
- **Cost Controls** — `supported_locales` config ensures translation workers only fire for intentionally targeted locales, not every incoming browser header.

### Developer UX — Visual Heatmap

A global floating inspector toggle injects an overlay state onto the application page:
- **Green** — verified human translations
- **Orange** — raw AI-generated drafts
- **Red** — ignored strings

While the heatmap is active, clicking any text directly in the layout opens an inline editable form via **Turbo Frames**, enabling real-time translation refinement without leaving the visual context of the page.

### Production Hardening — Memory Snapshot

- `lib/active_translate.rb` — main module; `configure` / `config` block; `load_snapshot(hash)` / `lookup(key, locale)` for O(1) prod lookups; `production_mode?` (true when not development and snapshot loaded)
- `lib/active_translate/engine.rb` — mounts as isolated namespace engine; includes `AtHelper` into ActionView; loads `config/active_translate_cache.rb` on boot if present
- The snapshot flattens all verified DB records into a single Ruby Hash file, wired into the deployment pipeline (intended companion to `assets:precompile`). If a translation exists it renders localized text; on miss it falls back gracefully to the source language string — zero database queries.

### Key Components

- `app/helpers/active_translate/at_helper.rb` — `at()` helper: in prod returns `lookup(key, locale) || text`; in dev renders `<at-t>` custom element with Stimulus data attrs
- `app/models/active_translate/entry.rb` — model with `translate_via_ai!` + Turbo Stream broadcast; **`Entry.generate_key_for(text)` is called but not yet defined**
- `app/javascript/active_translate/at_inspector_controller.js` — Stimulus: toggles heatmap CSS class on `<body>`
- `config/routes.rb` — `resources :entries` (only create) with member `verify`/`ignore`; `root` → dashboard
- `db/migrate/...` — `active_translate_entries` table: `key`+(sha1), `locale`, `original_text`, `translated_text`, `context_path`, `verified`, `ignored`

## Key quirks

- **No I18n keys in views** — just raw HTML text. The `TemplateHandler` regex-wraps visible text at render time.
- **Production** uses zero-DB hash snapshot (`config/active_translate_cache.rb`). No DB queries, no JS.
- **Development** relies on Stimulus + Turbo Streams for live translation updates.
- **CSRF Protection** — Stimulus controllers securely inherit document header meta-tokens to align with Rails' cross-site forgery mitigation.
- **Ignored strings** are marked `ignored: true` in the DB (not deleted) and render in red on the heatmap.
- `AiAdapter.translate(text, context:, target_locale:)` is a stub — wire it to `ruby-openai` or DeepL.
- `bin/rubocop` respects `rubocop-rails-omakase` style; no extra cops configured.
- CI only lints — no test step yet.
