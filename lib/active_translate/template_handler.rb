module ActiveTranslate
  class TemplateHandler
    TEXT_REGEX = /(?<Tag>>)([^<>\n\r]+)(?=<)/m

    def self.call(template, source)
      processed_source = source.gsub(TEXT_REGEX) do |match|
        content = $2.strip
        # Heuristic: must contain letters, not look like CSS/JS
        if content =~ /[a-zA-Z]/ && !content.include?("{")
          "#{$1}<%= at(#{content.inspect}, path: '#{template.short_identifier}') %>"
        else
          match
        end
      end
      ActionView::Template::Handlers::ERB.call(template, processed_source)
    end
  end
end
