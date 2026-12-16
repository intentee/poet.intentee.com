+++
title = "Internal links"
description = "Link to another page by path or stable document ID and navigate within a page by heading."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/starting-out/index"
after = "static-site-generator/building-blocks/code-blocks"
+++

Use a path relative to `content/`. Omit the file extension. This works from any directory, including a deeply nested page.

```markdown
[Home](index)
[About the author](about)
```

Those links point to `content/index.md` and `content/about.md`. If you add `content/lessons/first.md`, link to it with `[First lesson](lessons/first)`. For a directory index, use its full name, such as `lessons/index`. Poet resolves the public URL during the build.

## Link by document ID

Give a page a unique `id` in its front matter. Add `id = "author"` to the About page above any table headers. Now you can move the file without changing this link.

```markdown
[About the author](#author)
```

The same lookup works in a shortcode with `context.link_to("#author")`. A missing target, duplicate ID or link to a page with `render = false` causes a build error.

## Jump to a heading

In a Markdown link, `#author` means a document ID. For an ordinary in-page anchor use an HTML link that targets the heading’s generated ID.

```html
<a href="#jump-to-a-heading">Jump to a heading</a>
```

For generated navigation, use the actual IDs from the [table of contents](static-site-generator/building-blocks/table-of-contents).
