+++
title = "Layouts"
description = "Select a page layout and pass rendered content through nested shortcodes."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/references/index"
after = "static-site-generator/references/front-matter"
+++

A layout is the shortcode Poet calls to wrap a Markdown page. The front matter value `layout = "PageAbout"` selects `shortcodes/PageAbout.rhai`.

## Inputs and output

- `context` describes the current page and project.
- `props` contains the page’s `[props]` values for the selected layout.
- `content` contains the rendered Markdown body.

Return a `component` block. The outermost layout supplies the document structure, including the doctype, title, metadata and asset tags. See the [complete HTML layout](static-site-generator/starting-out/create-your-first-page).

## Nested layouts

```html label:"shortcodes/PageAbout.rhai"
fn template(context, props, content) {
  component {
    <LayoutMinimal>
      <article>{content}</article>
    </LayoutMinimal>
  }
}
```

Here `PageAbout` receives the Markdown body. `LayoutMinimal` receives the rendered article as its own `content`. Both see the same page context. Pass any additional [props](static-site-generator/references/using-props) explicitly to the wrapper.

If a page appears empty, check that each layer inserts `{content}` and that the outer layout actually renders a heading when you expect one.
