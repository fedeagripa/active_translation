require_relative "lib/active_translate/version"

Gem::Specification.new do |spec|
  spec.name        = "active_translate"
  spec.version     = ActiveTranslate::VERSION
  spec.authors     = [ "fedeagripa" ]
  spec.email       = [ "federicogagripa@gmail.com" ]
  spec.homepage    = "https://github.com/fagripa/active_translate"
  spec.summary     = "AI-powered I18n for Rails — Capture, Translate, Refine, Freeze. No YAML, no t('.key') lookups."
  spec.description = "ActiveTranslate replaces manual YAML-based internationalization with a Capture → Translate → Refine → Freeze loop. Write standard HTML, auto-extract strings at render time, translate contextually via AI, refine with a visual heatmap, and freeze into a zero-DB hash snapshot for production."
  spec.license     = "MIT"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/fagripa/active_translate"
  spec.metadata["changelog_uri"] = "https://github.com/fagripa/active_translate/blob/main/CHANGELOG.md"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 8.0.2.1"
  spec.add_dependency "stimulus-rails"
  spec.add_dependency "turbo-rails"
  spec.add_dependency "importmap-rails"
  spec.add_dependency "ruby-openai"
end
