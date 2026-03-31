module ActiveTranslate
  class Engine < ::Rails::Engine
    isolate_namespace ActiveTranslate

    initializer "active_translate.setup" do |app|
      ActiveSupport.on_load(:action_view) do
        include ActiveTranslate::AtHelper
      end
    end
  end
end
