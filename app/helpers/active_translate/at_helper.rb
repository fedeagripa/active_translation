module ActiveTranslate
  module AtHelper
    def at(text, path: nil)
      key = Entry.generate_key_for(text)
      locale = I18n.locale.to_s

      # 1. Production Path: High Speed, No JS, No DB
      if ActiveTranslate.production_mode?
        return ActiveTranslate.lookup(key, locale) || text
      end
      
      # 2. Development Path: Live Heatmap & AI Discovery
      content_tag("at-t", text, 
        id: "at_#{key}",
        class: "at-node", # Add logic here to check 'verified' status for CSS colors
        data: { 
          controller: "at-node",
          at_node_key_value: key,
          at_node_original_value: text,
          at_node_path_value: path
        }
      )
    end
  end
end
