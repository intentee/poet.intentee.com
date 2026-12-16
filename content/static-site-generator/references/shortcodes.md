+++
title = "Shortcodes"
description = "Look up the template function, page context, attributes and children."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/references/index"
after = "static-site-generator/references/layouts"
+++

Save each shortcode as a capitalized `.rhai` file under `shortcodes/`. A call to `&lt;Byline /&gt;` selects `shortcodes/Byline.rhai`. Lowercase tags produce HTML.

## Function contract

```html label:"shortcodes/Frame.rhai"
fn template(context, props, content) {
  component {
    <section class="frame">{content}</section>
  }
}
```

Poet calls `template` with three positional arguments. Use `context` for page information, `props` for attributes and `content` for the rendered children. A self-closing call has no child markup. The value of the final expression is the result.

## Page context

Markdown attribute expressions and templates share `context`. A template’s local variables, `props` and `content` do not automatically exist in Markdown expressions.

- `context.front_matter` exposes `title`, `description`, `render` and `props` for the page.
- `context.reference.basename` identifies the source page. `context.reference.canonical_link` gives its public URL.
- `context.link_to(path)` resolves a page path or document ID. `context.is_current_page(path)` returns a Boolean.
- `context.collection(name)` gets a named collection. `context.belongs_to(name)` checks membership in an existing collection. `context.primary_collection` selects the main collection for the page.
- `context.table_of_contents.headings` is available in the body and layout. Poet collects the headings first, so you can’t read this list inside a heading.
- `context.assets` manages [asset URLs and tags](static-site-generator/references/managing-assets).
- `context.is_watching` indicates a development build made by `poet watch`.

## Calling a shortcode

Place the opening and closing tags on their own lines when including Markdown children. You can also use the component inside another shortcode’s `component` block.

```markdown
<Frame>
  A **small** framed entry.
</Frame>
```

For an example with output, see [Write a shortcode](static-site-generator/building-blocks/repeatable-components).
