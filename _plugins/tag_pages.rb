# frozen_string_literal: true

# 为每个标签生成 /tags/<slug>/ 页面（替代 jekyll-archives，构建期完成，零运行时开销）
module TagPages
  class TagPage < Jekyll::PageWithoutAFile
    def initialize(site, tag, posts)
      slug = Jekyll::Utils.slugify(tag)
      super(site, site.source, File.join("tags", slug), "index.html")
      data["layout"] = "tag"
      data["title"] = tag
      data["tag"] = tag
      data["posts"] = posts
    end
  end

  class Generator < Jekyll::Generator
    priority :low

    def generate(site)
      site.tags.each do |tag, posts|
        site.pages << TagPage.new(site, tag, posts)
      end
    end
  end
end
