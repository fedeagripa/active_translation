# ActiveTranslate — TODO

## 🚀 DHH Priority Board — Ship Block

| # | Priority | What | Why |
|---|---|---|---|
| 1 | 🔴 **Now** | Wire `ruby-openai` in `AiAdapter` | The gem's central promise is broken without it. Everything else is scaffolding. |
| 2 | 🔴 **Now** | Fix CSRF scoping — only skip for `create` | Security issue. Non-negotiable before anyone can use this. |
| 3 | 🟡 **Next** | Delete `translate_via_ai!`, keep `TranslateJob` | Two code paths doing the same thing is tech debt on day one. |
| 4 | 🟡 **Next** | Create `ApplicationController` for engine | Engine convention. Shared CSRF policy, error handling, rescue_from. |
| 5 | 🟡 **Next** | Atomic snapshot write + rescue on `load` | Prevents a production outage on first deploy. |
| 6 | 🟡 **Next** | Remove inline `style="display:none"` from `_text_node.html.erb` | Bug fix. Controls are permanently invisible. |
| 7 | 🔵 **Soon** | Write one integration test (render → POST → job → broadcast) | Validates the 80% case, enables confident refactoring. |
| 8 | 🔵 **Soon** | Everything below in Tier 3 → Tier 4 | Iterate after ship block is cleared. |

---

## 🟡 Tier 3 — Robustness & Production Readiness

### Test suite
- [ ] Set up RSpec (`spec_helper.rb`, `rails_helper.rb`)
- [ ] Add `factory_bot_rails`, `database_cleaner`, `shoulda-matchers` to Gemfile
- [ ] Write model specs for `Entry` (validations, scopes, `generate_key_for`, `translate_via_ai!`)
- [ ] Write helper specs for `AtHelper#at` (production path, dev path, nil text, missing locale)
- [ ] Write controller specs for `EntriesController` (create, update, verify, ignore, show, edit)
- [ ] Write controller spec for `DashboardController#index`
- [ ] Write job specs for `TranslateJob` (success, skip, missing entry, error handling)
- [ ] Write system specs for the dashboard and heatmap workflow
- [ ] Add CI test job with DB setup alongside existing lint job

### AI Adapter (`lib/active_translate/ai_adapter.rb`)
- [ ] Wire to `ruby-openai` (or make pluggable via `ai_adapter_class` config)
- [ ] Add retry logic (exponential backoff) for transient API failures
- [ ] Add timeout configuration
- [ ] Add rate limiting / cost controls
- [ ] Handle `context:` and `target_locale:` parameters properly
- [ ] Implement `"SKIP"` logic with meaningful conditions
- [ ] Classify errors (transient vs permanent) for job retry/discard

### Template handler (`lib/active_translate/template_handler.rb`)
- [ ] Improve regex to skip `<script>`, `<style>`, `<!-- comments -->`, `<pre>`, `<code>` content
- [ ] Support non-Latin scripts (CJK, Arabic, Cyrillic) — currently only matches `[a-zA-Z]`
- [ ] Handle CDATA sections and DOCTYPE declarations
- [ ] Add test coverage for edge cases

### Snapshot serialization (`lib/tasks/active_translate_tasks.rake`)
- [ ] Replace `.inspect` with `JSON.generate` or `pretty_inspect` for stable serialization
- [ ] Add atomic write pattern (`Tempfile` + `rename`) to prevent corruption on interrupt
- [ ] Add validation that loaded data is a valid hash before calling `load_snapshot`
- [ ] Guard against code injection via `load` (validate structure before eval)

### Error handling (across all files)
- [ ] Add custom exception classes (`ActiveTranslate::Error`, etc.)
- [ ] Add `retry_on` / `discard_on` to `TranslateJob`
- [ ] Add `rescue_from ActiveRecord::RecordNotFound` to controllers
- [ ] Add nil guards and edge-case handling in `AtHelper#at`
- [ ] Wrap snapshot `load` in `engine.rb` with rescue for corrupt cache files

### CSRF protection (`app/controllers/active_translate/entries_controller.rb`)
- [ ] Scope `skip_before_action :verify_authenticity_token` to only the `create` action (called from Stimulus)
- [ ] Keep CSRF verification for `update`, `verify`, `ignore` — these should require genuine session context

### Stimulus controllers (`app/javascript/active_translate/application.js`)
- [ ] Add error handling (try/catch) around `fetch` calls in `apiFetch`
- [ ] Add debouncing to `registerMissing()` — avoid 100 simultaneous POSTs on page load
- [ ] Add `AbortController` timeout to fetch calls
- [ ] Handle `localStorage` exceptions (Safari private browsing) in `AtInspectorController`

### CSS — Missing styling
- [ ] Apply `at-verified` class in helper/partial (green heatmap never shows)
- [ ] Add `at-ignored` CSS rules (red heatmap never shows)
- [ ] Remove inline `style="display:none"` from `_text_node.html.erb` (overrides CSS hover)

### Strong parameters
- [ ] Remove `:verified` and `:ignored` from `entry_params` if mass assignment is not intentional
- [ ] Or add authorization check before allowing verify/ignore updates

### XSS
- [ ] Sanitize `key` in `id: "at_#{key}"` within `AtHelper#at` to prevent attribute injection

## 🟢 Tier 4 — Polish & Maturity

### Configuration
- [ ] Add `ai_adapter_class` config option for pluggable AI adapters
- [ ] Add `auto_discovery` toggle (enable/disable client-side registration)
- [ ] Add `inspector_enabled` toggle
- [ ] Add `queue_name` config for background job queue
- [ ] Add `fallback_to_original` boolean
- [ ] Add `cache_path` config to customize snapshot location

### Database
- [ ] Add `limit: 40` to `key` column (SHA1 hexdigest is exactly 40 chars)
- [ ] Consider charset/collation for non-Latin locale support
- [ ] Add partial index on `translated_text` for freeze task performance

### Asset pipeline
- [ ] Replace Tailwind CDN in admin layout with `tailwindcss-rails` gem for production
- [ ] Remove or implement Alpine.js (`x-show` references in layout without Alpine loaded)
- [ ] Add `app/assets/config/active_translate/manifest.js` with proper link directives (Sprockets compat)

### Documentation
- [ ] Create `CONTRIBUTING.md`
- [ ] Create `SECURITY.md`
- [ ] Create `CODE_OF_CONDUCT.md`
- [ ] Resolve LICENSE/MIT-LICENSE duplication (done — keep `LICENSE`)

### CI
- [ ] Add Ruby version matrix (3.2, 3.3, 3.4) to CI
- [ ] Add Rails version matrix (7.x, 8.x) to CI
- [ ] Add code coverage reporting (SimpleCov)
- [ ] Add DB setup step for test job

### General
- [ ] Freeze `Configuration` after boot to prevent thread-safety issues
- [ ] Add YARD annotations to public API methods
- [ ] Review and align method names across model/job (`translate_via_ai!` vs `TranslateJob` duplication)
