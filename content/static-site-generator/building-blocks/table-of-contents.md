+++
title = "Build a table of contents"
description = "Turn Markdown section headings into links on the current page."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/building-blocks/index"
after = "static-site-generator/building-blocks/collections-navigation"
+++

The “On this page” list on wide screens comes from the current page’s Markdown headings. Each heading provides an ID, a depth and its content.

<Figure
  src="resources/media/table-of-contents/table-of-contents.avif"
  alt="Section links beside the introduction to Poet."
  width="235" height="172"
/>

## Add section headings

Add two sections to `content/index.md` below the front matter.

```markdown
## Morning

The lake was still.

## Evening

A breeze came in from the hills.
```

Use distinct headings with plain text. Repeated headings can generate identical IDs. A link inside a heading would put one link inside another in this example.

## Render the links

Create this component and place `&lt;Contents /&gt;` before `{content}` in the [layout](static-site-generator/references/layouts). Read `context.table_of_contents` when rendering the layout, after Poet has processed the page.

```html label:"shortcodes/Contents.rhai"
fn link(heading) {
  component { <a href={"#" + heading.id}>{heading.content}</a> }
}

fn template(context, props, content) {
  let sections = context.table_of_contents.headings
    .filter(|heading| heading.depth == 2);
  component {
    {if !sections.is_empty() {
      component {
        <nav aria-label="On this page">
          <strong>On this page</strong>
          {sections.map(link)}
        </nav>
      }
    }}
  }
}
```

The links jump to Morning and Evening. Filter before checking whether the list is empty. A page with only third-level headings then has no empty navigation label. Use CSS to display each link on a separate line.
