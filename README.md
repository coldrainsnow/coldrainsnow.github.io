# Neil'Blog

个人技术博客，记录 C++、计算机图形学、CAD 二次开发与服务端工程方面的学习笔记。

- 纯 [Jekyll](https://jekyllrb.com/) 构建，不依赖任何第三方主题或前端框架
- 零 JavaScript、零网络字体、单 CSS 文件
- 文章用 Markdown 写在 `_posts/`，图片放在 `images/`

## 本地运行

```console
$ bundle install
$ bundle exec jekyll serve
```

## 目录

```
_config.yml      站点配置
_layouts/        页面模板（default / home / post / page / tag）
_includes/       公共片段（head / header / footer / post-list）
_plugins/        构建期插件（标签页生成、文章目录、图片懒加载）
assets/css/      样式（唯一一份 style.css）
_posts/          文章
images/          文章配图（WebP）
```
