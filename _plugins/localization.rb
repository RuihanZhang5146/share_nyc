require "digest"
require "json"
require "nokogiri"
require "set"

# English is rendered once by Jekyll. Locale versions share the same layout,
# data-backed contacts, anchors, forms, and URLs.
module ShareLocalization
  TEXT_ATTRIBUTES = %w[aria-label alt placeholder title].freeze
  TO_TRANSLATE = "//*[@aria-label or @alt or @placeholder or @title]".freeze
  SKIP_TEXT = %w[script style code svg time].freeze
  REVIEWED = "human_reviewed".freeze
  SAFETY_PATH = %r{\A/(?:\z|emergency/|guide/|universities/|resources/|scenarios/|new-to-nyc/)}.freeze

  class Build
    def initialize(site)
      @site = site
      @base = site.baseurl.to_s.sub(%r{/$}, "")
      @config = site.data.fetch("locales")
      @english_ui = site.data.dig("i18n", "en", "interface")
      @public = ENV["SHARE_PUBLIC_BUILD"] == "1"
    end

    def run
      index = @site.pages.find { |page| page.url == "/search-index.json" }
      return unless index

      entries = @site.pages + @site.collections.fetch("articles").docs
      @pages = entries.select { |entry| entry.output&.include?("<!doctype html>") }.to_h { |entry| [entry.url, entry] }
      sources = @pages.transform_values { |entry| entry.output.dup }
      search_entries = JSON.parse(index.output)
      export_snapshot(sources, search_entries) if ENV["SHARE_I18N_EXPORT"]

      @pages.each do |route, entry|
        document = parse(sources.fetch(route))
        decorate(document, route, "en")
        entry.output = document.to_html
      end

      @config.each_key do |code|
        next if code == "en"

        data = @site.data.dig("i18n", code) || {}
        ui = @english_ui.merge(data.fetch("interface", {}))
        messages = @site.data.dig("localized", code) || {}
        fallback_routes = @pages.keys.select do |route|
          build_page(sources.fetch(route), route, code, data, ui, messages)
        end.to_set
        build_index(search_entries, code, data, messages, fallback_routes)
      end
    end

    private

    def parse(html)
      Nokogiri::HTML5(html)
    end

    def normalized(text)
      text.to_s.gsub(/[[:space:]]+/, " ").strip
    end

    def eligible?(node)
      node.ancestors.none? do |ancestor|
        SKIP_TEXT.include?(ancestor.name) || ancestor["translate"] == "no"
      end
    end

    def units(document)
      document.xpath("//text()").each do |node|
        yield(node, nil, normalized(node.content)) if eligible?(node)
      end
      document.xpath(TO_TRANSLATE).each do |node|
        next unless eligible?(node) && node["translate"] != "no"

        TEXT_ATTRIBUTES.each { |field| yield(node, field, normalized(node[field])) if node[field] }
      end
      document.css("meta[name='description']").each { |node| yield(node, "content", normalized(node["content"])) }
      document.css("[data-translate-copy]").each { |node| yield(node, :phrase, normalized(node["data-translate-copy"])) }
    end

    def translatable?(text)
      text.match?(/[[:alpha:]]/) && !%w[SHARE NYC NY NYPD FDNY MTA CUIMC OIE SVR ISSO GitHub NYC311 OMNY].include?(text)
    end

    def translate(document, messages)
      units(document) do |node, field, source|
        next unless translatable?(source)

        target = messages[source]
        if field == :phrase
          node.content = target if target && target != source
        elsif field
          node[field] = target if target
        elsif target
          prefix = node.content[/\A[[:space:]]*/]
          suffix = node.content[/[[:space:]]*\z/]
          node.content = prefix + target + suffix
        elsif node.parent&.ancestors&.any? { |parent| parent.name == "main" }
          # Screen readers use the English pronunciation for missing segments.
          fallback = Nokogiri::XML::Node.new("span", document)
          fallback["lang"] = "en"
          fallback.content = node.content
          node.replace(fallback)
        end
      end
    end

    def revision(document)
      main = document.at_css("main").dup
      main.css("[href], [src]").each do |node|
        %w[href src].each do |field|
          node[field] = unprefix(node[field]) if node[field]&.start_with?("/")
        end
      end
      Digest::SHA256.hexdigest(main.to_html)
    end

    def rewrite_links(document, code)
      document.css("[href], [src], form[action], [data-index]").each do |node|
        %w[href src action data-index].each do |attribute|
          value = node[attribute]
          next unless value&.start_with?("/") && !value.start_with?("//")

          path, remainder = unprefix(value).split(/(?=[?#])/, 2)
          if @pages.key?(path) || path == "/search-index.json"
            node[attribute] = @base + localized_path(path, code) + remainder.to_s
          elsif path.start_with?("/assets/")
            node[attribute] = @base + path + remainder.to_s
          end
        end
      end
    end

    def decorate(document, route, current)
      document.at_css("html")["lang"] = current
      document.at_css("html")["data-site-base"] = @base
      document.at_css("html")["dir"] = @config.fetch(current).fetch("direction", "ltr")
      head = document.at_css("head")
      canonical = ENV.fetch("PAGES_ORIGIN", @site.config["url"]).to_s.sub(%r{/$}, "") + @base
      (@config.keys + ["x-default"]).each do |code|
        alternate = Nokogiri::XML::Node.new("link", document)
        alternate["rel"] = "alternate"
        alternate["hreflang"] = code
        alternate["href"] = canonical + localized_path(route, code == "x-default" ? "en" : code)
        head.add_child(alternate)
      end
      hint = Nokogiri::XML::Node.new("link", document)
      hint["rel"] = "canonical"
      hint["href"] = canonical + localized_path(route, current)
      head.add_child(hint)

      document.css("[data-language]").each do |link|
        language = link["data-language"]
        link["href"] = @base + localized_path(route, language)
        link["hreflang"] = language
        link["aria-current"] = "true" if current == language
      end
    end

    def localized_path(route, code)
      prefix = @config.fetch(code).fetch("path")
      prefix.empty? ? route : "/#{prefix}#{route}"
    end

    def unprefix(value)
      @base.empty? ? value : value.delete_prefix(@base + "/").then { |suffix| suffix == value ? value : "/" + suffix }
    end

    def article_translation(route, code)
      article = @pages.fetch(route)
      return unless article.is_a?(Jekyll::Document)

      slug = article.data.fetch("article_id")
      file = File.join(@site.source, "_locales", code, "#{slug}.md")
      return unless File.file?(file)

      front_matter, markdown = File.read(file).split(/^---\s*$\n/, 3).drop(1)
      return unless front_matter && markdown

      [SafeYAML.load(front_matter), markdown]
    end

    def build_page(html, route, code, data, ui, messages)
      document = parse(html)
      main = document.at_css("main")
      source_revision = revision(document)
      article = article_translation(route, code)
      metadata = article ? article.first : data.dig("pages", route)
      status = metadata&.fetch("translation_status", "translation_pending") || "translation_pending"
      if status == REVIEWED && !(metadata["translation_reviewed_by"] && metadata["translation_reviewed_date"])
        status = "human_review_pending"
      end
      status = "translation_needs_update" if metadata && metadata["source_revision"] != source_revision
      metadata_missing = @pages.fetch(route).is_a?(Jekyll::Document) && article.nil?
      fallback = metadata_missing || %w[translation_pending translation_needs_update].include?(status) ||
                 (@public && route.match?(SAFETY_PATH) && status != REVIEWED)

      if fallback
        preserved = main.dup
        translate(document, messages)
        main = document.at_css("main")
        main.inner_html = preserved.inner_html
        main["lang"] = "en"
      else
        translate(document, messages)
        if article
          converter = @site.find_converter_instance(Jekyll::Converters::Markdown)
          main.at_css("[data-article-body]").inner_html = converter.convert(article.last)
        end
      end

      rewrite_links(document, code)
      decorate(document, route, code)
      document.at_css("#share-ui").content = JSON.generate(ui).gsub("<", "\\u003c")
      insert_notice(document, route, status, fallback, ui, code) if fallback || status != REVIEWED
      add_output(localized_path(route, code), document.to_html)
      fallback
    end

    def insert_notice(document, route, status, fallback, ui, code)
      notice = Nokogiri::XML::Node.new("aside", document)
      notice["class"] = "translation-note"
      notice["lang"] = code
      notice["data-translation-status"] = status
      info = Nokogiri::XML::Node.new("span", document)
      info.content = "#{ui.fetch(status)} · #{ui.fetch(fallback ? 'fallback_notice' : 'translation_notice')}"
      link = Nokogiri::XML::Node.new("a", document)
      link["href"] = @base + route
      link["hreflang"] = "en"
      link.content = ui.fetch("english_source")
      notice.add_child(info)
      notice.add_child(link)
      document.at_css("main").prepend_child(notice)
    end

    def build_index(entries, code, data, messages, fallback_routes)
      localized = entries.map do |entry|
        url = unprefix(entry.fetch("url"))
        key, remainder = url.split(/(?=[?#])/, 2)
        fallback = fallback_routes.include?(key)
        captions = fallback ? {} : messages
        {
          "url" => @base + localized_path(key, code) + remainder.to_s,
          "lang" => fallback ? "en" : code,
          "title" => captions.fetch(normalized(entry["title"]), entry["title"]),
          "summary" => captions.fetch(normalized(entry["summary"]), entry["summary"]),
          "tags" => [entry["title"], entry["tags"], messages[normalized(entry["tags"])], data.dig("search_aliases", url)].compact.join(" "),
          "priority" => entry.fetch("priority", 0)
        }
      end
      add_output(localized_path("/search-index.json", code), JSON.generate(localized))
    end

    def add_output(route, content)
      filename = route.end_with?("/") ? "#{route}index.html" : route
      page = Jekyll::PageWithoutAFile.new(@site, @site.source, File.dirname(filename).delete_prefix("/"), File.basename(filename))
      page.output = content
      @site.pages << page
    end

    def export_snapshot(sources, index)
      target = ENV.fetch("SHARE_I18N_EXPORT")
      FileUtils.mkdir_p(target)
      words = { "interface" => Set.new, "content" => Set.new }
      revisions = {}
      articles = {}

      sources.each do |route, html|
        document = parse(html)
        revisions[route] = revision(document)
        units(document) do |node, _, text|
          next unless translatable?(text)

          bucket = node.ancestors.any? { |item| item.name == "main" } ? "content" : "interface"
          words[bucket] << text
        end
        article = @pages.fetch(route)
        if article.is_a?(Jekyll::Document)
          articles[route] = {
            "id" => article.data.fetch("article_id"),
            "body" => document.at_css("[data-article-body]").inner_html
          }
        end
      end
      index.each do |entry|
        %w[title summary tags].each { |field| words["content"] << normalized(entry[field]) if translatable?(normalized(entry[field])) }
      end
      words["interface"].merge(@english_ui.values)
      File.write(File.join(target, "source.json"), JSON.pretty_generate({
        "strings" => words.transform_values(&:to_a),
        "revisions" => revisions,
        "articles" => articles,
        "search" => index
      }))
    end
  end
end

Jekyll::Hooks.register :site, :post_render do |site|
  ShareLocalization::Build.new(site).run
end
