module ActiveTranslate
  module Generators
    class InstallGenerator < Rails::Generators::Base
      source_root File.expand_path("templates", __dir__)

      desc "Creates ActiveTranslate initializer and mounts the engine in routes."

      def copy_initializer
        template "initializer.rb", "config/initializers/active_translate.rb"
      end

      def mount_engine
        route "mount ActiveTranslate::Engine => \"/active_translate\""
      end

      def add_importmap_pins
        unless File.exist?(Rails.root.join("config/importmap.rb"))
          say "config/importmap.rb not found. Run `bin/rails importmap:install` first.", :yellow
          return
        end

        append_to_file "config/importmap.rb" do
          %(\n# ActiveTranslate\npin "active_translate", to: "active_translate/application.js"\n)
        end
      end

      def register_controllers
        index_path = Rails.root.join("app/javascript/controllers/index.js")
        return unless File.exist?(index_path)

        append_to_file index_path do
          %(\nimport { registerActiveTranslate } from "active_translate"\nregisterActiveTranslate(application)\n)
        end
      end

      def run_migrations
        rake "active_translate:install:migrations"
      end
    end
  end
end
