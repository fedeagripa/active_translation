#!/usr/bin/env bash
set -euo pipefail

ENGINE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TEST_DIR="/tmp/active_translate_test_$(date +%s)"
RAILS_NEW_ARGS=${RAILS_NEW_ARGS:---skip-git --skip-action-mailer --skip-action-mailbox --skip-active-storage --skip-action-text}

echo "==> Creating test Rails app at $TEST_DIR"
cd /tmp && rails new "$TEST_DIR" $RAILS_NEW_ARGS
cd "$TEST_DIR"

echo ""
echo "==> Pointing Gemfile to local engine"
ruby -e "
  gemfile = 'Gemfile'
  lines = File.readlines(gemfile)
  # Inject active_translate before the rails gem
  idx = lines.index { |l| l.match?(/^gem ['\"]rails['\"]/) }
  lines.insert(idx, %(gem \"active_translate\", path: \"$ENGINE_DIR\"\n))
  File.write(gemfile, lines.join)
"

echo ""
echo "==> Bundle install"
bundle install --quiet

echo ""
echo "==> Running install generator"
bin/rails generate active_translate:install
bin/rails db:migrate

echo ""
echo "==> Writing config/initializers/active_translate.rb"
cat > config/initializers/active_translate.rb <<RUBY
ActiveTranslate.configure do |config|
  config.supported_locales = [ :en, :es, :fr ]
  config.native_locale = :en
  config.ai_model = "gpt-4o"
  config.ai_adapter_class = ActiveTranslate::AiAdapter  # stub — no API key needed
end
RUBY

echo ""
echo "==> Creating test controller"
cat > app/controllers/welcome_controller.rb <<RUBY
class WelcomeController < ApplicationController
  def index
  end
end
RUBY

echo ""
echo "==> Creating test view"
mkdir -p app/views/welcome
cat > app/views/welcome/index.html.erb <<ERB
<h1>Welcome to our app</h1>
<p>This paragraph will be auto-captured for translation.</p>
<button>Click here</button>
<p>Another string for the AI to translate.</p>
ERB

echo ""
echo "==> Adding root route"
ruby -e "
  routes = 'config/routes.rb'
  lines = File.readlines(routes)
  # Insert root route before the closing end
  idx = lines.rindex { |l| l =~ /^\s*end\s*$/ }
  lines.insert(idx, %(  root \"welcome#index\"\n))
  File.write(routes, lines.join)
"

echo ""
echo "==> Precompiling assets (to verify asset pipeline)"
bin/rails assets:precompile 2>&1 | tail -2

echo ""
echo "==> Running the engine's integration test"
cd "$ENGINE_DIR"
bundle exec rspec spec/integration/translation_flow_spec.rb

echo ""
echo "==> Freezing snapshot"
cd "$TEST_DIR"
bin/rails active_translate:freeze

echo ""
echo "==> Snapshot contents:"
cat config/active_translate_cache.rb

echo ""
echo ""
echo "============================================"
echo "  Test drive complete!"
echo "============================================"
echo ""
echo "  App:       $TEST_DIR"
echo "  Start it:  cd $TEST_DIR && bin/rails server"
echo "  Home:      http://localhost:3000"
echo "  Dashboard: http://localhost:3000/active_translate"
echo ""
echo "  The engine is configured with the stub AI adapter."
echo "  To use real AI, set OPENAI_API_KEY and change"
echo "  ai_adapter_class to ActiveTranslate::AiAdapters::Openai"
echo "  in config/initializers/active_translate.rb"
echo "============================================"
