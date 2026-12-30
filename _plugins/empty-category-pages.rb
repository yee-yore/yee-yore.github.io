# frozen_string_literal: true

# jekyll-archives only creates pages for categories that already contain posts.
# Supply empty destinations; let its normal archives take over after publication.
module Jekyll
  class EmptyCategoryPages < Generator
    safe true
    priority :lowest

    def generate(site)
      site.data.fetch("category_children", {}).each_value do |children|
        children.each do |name|
          next unless site.categories[name].to_a.empty?

          slug = Jekyll::Utils.slugify(name)
          page = PageWithoutAFile.new(site, site.source, "categories/#{slug}", "index.html")
          page.data.merge!("layout" => "page", "title" => name)
          page.content = "아직 작성된 글이 없습니다.\n"
          site.pages << page
        end
      end
    end
  end
end
