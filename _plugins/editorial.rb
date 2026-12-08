# Keep unpublished guidance out of both generated pages and Liquid listings.
Jekyll::Hooks.register :site, :post_read do |site|
  articles = site.collections.fetch("articles").docs
  articles.select! { |article| article.data["status"] == "published" }
  articles.each do |article|
    fields = article.data
    unless fields["last_reviewed"] && fields["sources"].is_a?(Array) && !fields["sources"].empty?
      raise Jekyll::Errors::FatalException, "Published article needs a source-check date and references: #{article.relative_path}"
    end
  end
end
