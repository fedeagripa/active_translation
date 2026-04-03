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
      load cache_path if File.exist?(cache_path)
    end
  end
end
