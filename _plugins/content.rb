# frozen_string_literal: true

# 文章正文增强（构建期完成，不增加任何前端 JS）：
#   · 从 h1–h3 生成目录，存入 page.toc
#   · 给正文图片加上原生懒加载
module PostEnhance
  HEADING = %r{<h([1-3])\b([^>]*)>(.*?)</h\1>}mi

  module_function

  def toc_for(html)
    items = []
    html.scan(HEADING) do |level, attrs, inner|
      id = attrs[/\bid="([^"]+)"/, 1]
      text = inner.gsub(%r{<[^>]+>}, "").strip
      next if id.nil? || text.empty?

      items << { level: level.to_i, id: id, text: text }
    end
    return nil if items.size < 3

    render(tree(items))
  end

  def tree(items)
    root = { level: 0, children: [] }
    stack = [root]
    items.each do |item|
      node = item.merge(children: [])
      stack.pop while stack.size > 1 && stack.last[:level] >= node[:level]
      stack.last[:children] << node
      stack << node
    end
    root[:children]
  end

  def render(nodes)
    return "" if nodes.empty?

    "<ul>" + nodes.map do |node|
      %(<li><a href="##{node[:id]}">#{node[:text]}</a>#{render(node[:children])}</li>)
    end.join + "</ul>"
  end
end

Jekyll::Hooks.register :posts, :post_convert do |post|
  post.data["toc"] = PostEnhance.toc_for(post.content)
end

Jekyll::Hooks.register :posts, :post_render do |post|
  post.output = post.output.gsub(%r{<img\s(?!loading)}, '<img loading="lazy" decoding="async" ')
end
