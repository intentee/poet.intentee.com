+++
title = "Rhai components"
description = "Learn where Rhai expressions and markup go in a Poet shortcode."
layout = "LayoutDocumentationPage"
id = "templating-engine-initial-page"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/building-blocks/index"
after = "static-site-generator/building-blocks/previous-next-navigation"
+++

Poet uses [Rhai](https://rhai.rs/book/) to run shortcode functions during a build. A `component` block lets you write HTML and call other components inside Rhai. The browser receives the rendered markup.

## Run logic before the markup

Create `shortcodes/Byline.rhai`. This component chooses a credit before it renders a paragraph.

```html label:"shortcodes/Byline.rhai"
fn template(context, props, content) {
  let author = if "author" in props {
    props.author
  } else {
    "the team"
  };
  component {
    <p class="byline">By {author}</p>
  }
}
```

## Call the component

Place either call on its own line in Markdown, or inside a layout’s `component` block.

```markdown
<Byline />

<Byline author="Ada" />
```

The first prints “By the team”. The second prints “By Ada”. Use braces for expressions and quotes for literal attributes. For browser interactions such as the copy buttons on this page, [load a script](static-site-generator/references/managing-assets).

If you already use React, compare [Poet’s syntax with JSX](templating-engine/poet-and-jsx-differences).
