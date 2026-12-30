# frozen_string_literal: true

# Run after a production build: bundle exec ruby tools/check-categories.rb _site
require "nokogiri"
require "pathname"
require "jekyll"

site = Pathname.new(ARGV.fetch(0, "_site"))
source = File.expand_path("..", __dir__)
build = Jekyll::Site.new(Jekyll.configuration("source" => source, "quiet" => true))
build.read
expected_posts = build.categories.fetch("OSCP", [])

def check(condition, message)
  abort "FAIL: #{message}" unless condition
  puts "PASS: #{message}"
end

red_team = Nokogiri::HTML(site.join("red-team/index.html").read)
check(red_team.at_css('h3 a[href="/categories/oscp/"]')&.text == "OSCP",
      "Red Team lists OSCP at the same heading level as its existing categories")
%w[Reconnaissance Vulnerability\ Assessment].each do |name|
  check(red_team.css("h3").any? { |heading| heading.text.strip == name },
        "Red Team preserves #{name}")
end

categories = Nokogiri::HTML(site.join("categories/index.html").read)
oscp = categories.at_css('a[href="/categories/oscp/"]')
check(oscp && oscp.ancestors(".categories").first&.at_css('.card-header a')&.text&.strip == "Red Team",
      "Categories lists OSCP under Red Team")
check(oscp.parent.text.match?(/\b#{expected_posts.size}\s+posts?\b/),
      "OSCP menu count matches published posts")

archive = site.join("categories/oscp/index.html")
check(archive.file?, "OSCP destination exists")
page = Nokogiri::HTML(archive.read)
check(page.css("h1").any? { |heading| heading.text.strip.start_with?("OSCP") },
      "OSCP destination has its title")
if expected_posts.empty?
  check(page.text.include?("아직 작성된 글이 없습니다."), "OSCP destination explains its empty state")
else
  check(!page.css("main").text.include?("아직 작성된 글이 없습니다."),
        "Populated OSCP no longer shows the empty state")
  expected_posts.each do |post|
    check(page.css("#page-category a").any? { |link| link["href"] == post.url && link.text == post.data["title"] },
          "OSCP archive lists #{post.data['title']}")
    check(red_team.css("a").any? { |link| link["href"] == post.url },
          "Red Team lists #{post.data['title']}")
  end
end

[red_team, categories].each do |document|
  document.css('a[href^="/categories/"]').each do |link|
    target = link["href"].delete_prefix("/")
    check(site.join(target, "index.html").file?, "Category link resolves: #{link['href']}")
  end
end

# Exercise archive hand-off in memory; never add a placeholder post to the source.
build.categories["OSCP"] = [build.posts.docs.first]
build.generate
oscp_pages = build.pages.select { |candidate| candidate.url == "/categories/oscp/" }
check(oscp_pages.size == 1, "A populated OSCP category has exactly one archive")
check(oscp_pages.first.data["layout"] == "category" && oscp_pages.first.posts.size == 1,
      "The normal post archive replaces the empty page once OSCP has posts")
