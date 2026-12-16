+++
title = "Using props"
description = "Pass attributes to shortcodes and use front matter to show a video on one page."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[props]
show_video = true

[[collection]]
name = "docs"
parent = "static-site-generator/references/index"
after = "static-site-generator/references/shortcodes"
+++

Props are named values for a particular component call. The page context stays the same as you nest components. Their props can differ.

## Pass an attribute

```markdown
<Byline author="Ada" />
```

The [Byline component](templating-engine/what-are-rhai-components) receives `"Ada"` as `props.author`. Use `"author" in props` to check for an optional attribute before reading it. For a Boolean, write `visible={true}`. The string `"false"` is still a string.

## Pass values from a page

We use the same layout for every page in the documentation. How do we show a video at the bottom of just this page?

We set `show_video` in this page’s front matter. Here’s a shorter version of the header, including the collection our layout uses.

```markdown
+++
title = "Using props"
description = "Show a video on this page."
layout = "LayoutDocumentationPage"

[props]
show_video = true

[[collection]]
name = "docs"
+++
```

The selected layout receives `props.show_video`. The same value is available via `context.front_matter.props.show_video`. To pass a setting to a child, write it as an attribute, for example `&lt;Player visible={props.show_video} /&gt;` if you have defined a Player component.

## Inspect the result

This is the condition in the documentation layout. The example uses this site’s video asset and leaves out its poster.

```html label:"Inside the layout’s component block"
{if "show_video" in props && props.show_video {
  component {
    <video controls muted playsinline preload="none">
      <source src={context.assets.file("resources/media/cat.webm")} type="video/webm">
    </video>
  }
}}
```

On this page, `show_video` is true, so you should see the player below. If you omit the flag or set it to false, the layout skips the player.
