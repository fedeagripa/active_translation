module ActiveTranslate
  class TemplateHandler
    TEXT_REGEX = /(?<Tag>>)([^<>\n\r]+)(?=<)/m
    SKIP_TAGS = %w[button a script style textarea option label title select code pre]

    def self.call(template, source)
      processed_source = source.gsub(TEXT_REGEX) do |match|
        m = Regexp.last_match
        content = m[2].strip
        preceding = m.pre_match

        if skip?(preceding) || !content.match?(/[a-zA-Z]/) || content.include?("{")
          match
        else
          "#{m[1]}<%= at(#{content.inspect}, path: '#{template.short_identifier}') %>"
        end
      end
      ActionView::Template::Handlers::ERB.call(template, processed_source)
    end

    def self.skip?(preceding)
      SKIP_TAGS.any? do |tag|
        preceding.scan(/<#{tag}[>\s]/).size > preceding.scan(/<\/#{tag}>/).size
      end
    end
  end
end
