+++
title = "Poet and JSX"
description = "Translate JSX patterns into Rhai expressions, attributes and child content."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/building-blocks/index"
after = "templating-engine/what-are-rhai-components"
+++

Poet’s markup looks familiar if you write JSX. The expressions between braces run in Rhai during generation. There is no React runtime on the page unless you add one.

## Attributes and children

Compare a JSX wrapper with the equivalent Poet shortcode.

```js label:"JSX"
function Banner(props) {
  return <aside className="banner">{props.children}</aside>;
}
```

```html label:"shortcodes/Banner.rhai"
fn template(context, props, content) {
  component {
    <aside class="banner">{content}</aside>
  }
}
```

Use HTML attribute names like `class`. Child markup arrives in the separate `content` argument. A `component` block can contain several sibling elements without a fragment wrapper.

## Text and markup

Poet inserts the result of a body expression like `{content}` as markup. This lets you nest rendered components. If you’re inserting plain text from another source, escape it first. In dynamic HTML attribute values, Poet escapes double quotes.

## Conditions and switches

Rhai’s `if` and `switch` are expressions. Both branches below forward the same child content. The example uses the [Note shortcode](static-site-generator/building-blocks/repeatable-components) and the Banner above.

```html label:"shortcodes/Callout.rhai"
fn template(context, props, content) {
  let kind = if "type" in props { props.type } else { "note" };
  component {
    {switch kind {
      "note" => component { <Note>{content}</Note> },
      "banner" => component { <Banner>{content}</Banner> },
      _ => error("Unknown callout type"),
    }}
  }
}
```

## Conditional classes

Poet’s `clsx` helper takes a map of class names to conditions. In a component, this adds `draft` only when the attribute is present and true.

```html
<div class={clsx(#{
  "entry": true,
  "draft": "draft" in props && props.draft,
})}>{content}</div>
```

Use `draft={true}` to pass a Boolean. Quoted values such as `draft="true"` are strings.
