require_relative "lib/active_translate/version"

Gem::Specification.new do |spec|
  spec.name        = "active_translate"
  spec.version     = ActiveTranslate::VERSION
  spec.authors     = [ "fedeagripa" ]
  spec.email       = [ "federicogagripa@gmail.com" ]
  spec.homepage    = "https://github.com/fagripa/active_translate"
  spec.summary     = "Summary of ActiveTranslate."
  spec.description = " Description of ActiveTranslate."
  spec.license     = "MIT"

  # Prevent pushing this gem to RubyGems.org. To allow pushes either set the "allowed_push_host"
  # to allow pushing to a single host or delete this section to allow pushing to any host.
  spec.metadata["allowed_push_host"] = "TODO: Set to 'http://mygemserver.com'"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/fagripa/active_translate"
  spec.metadata["changelog_uri"] = "https://github.com/fagripa/active_translate/blob/main/CHANGELOG.md"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 8.0.2.1"
end
