module ActiveTranslate
  class Engine < ::Rails::Engine
    isolate_namespace ActiveTranslate

    initializer "active_translate.setup" do |app|
      ActiveSupport.on_load(:action_view) do
        include ActiveTranslate::AtHelper
      end
    end

    initializer "active_translate.load_cache" do
      cache_path = Rails.root.join("config", "active_translate_cache.rb")
      if File.exist?(cache_path)
        begin
          load cache_path
        rescue => e
          Rails.logger.warn("[ActiveTranslate] Failed to load cache: #{e.message}")
        end
      end
    end

    initializer "active_translate.importmap" do |app|
      app.config.importmap.paths << root.join("config/importmap.rb") if app.config.respond_to?(:importmap)
    end

    initializer "active_translate.assets" do |app|
      app.config.assets.paths << root.join("app/javascript") if app.config.respond_to?(:assets)
    end
  end
end
