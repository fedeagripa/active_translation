module ActiveTranslate
  module AtHelper
    def at(text, path: nil)
      key = Entry.generate_key_for(text)
      
      # In a real app, we'd check the DB here first to see if we already have it
      content_tag("at-t", text, 
        id: "at_#{key}",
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
