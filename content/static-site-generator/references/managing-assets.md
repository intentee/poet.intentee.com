+++
title = "Manage assets"
description = "Register styles and scripts, render their HTML tags and resolve bundled file URLs."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/references/index"
after = "static-site-generator/references/where-to-put-css-js-assets"
+++

The asset manager maps source paths in `esbuild-meta.json` to the URLs used by the current build. Prepare the [asset pipeline](static-site-generator/references/where-to-put-css-js-assets) before using it.

## Register and render

Call `context.assets.add(path)` to register a stylesheet or script entry point. Call `context.assets.render()` to insert the generated tags. Put the latter in the outer layout after the assets have been registered.

```html label:"shortcodes/LayoutMinimal.rhai"
fn template(context, props, content) {
  context.assets.add("resources/css/layout-minimal.css");
  component {
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>{context.front_matter.title}</title>
        <meta name="description" content={context.front_matter.description}>
        {context.assets.render()}
      </head>
      <body>
        <h1>{context.front_matter.title}</h1>
        {content}
      </body>
    </html>
  }
}
```

Depending on the bundle, this emits stylesheet links, scripts and preload hints. When the bundler includes a hash in the output filename, the generated URL uses that hash.

## Resolve a URL

- `context.assets.file(path)` returns the URL for a single static file. Use that URL in `src` or `href`. For JavaScript and CSS bundles, use `add` and `render`.
- `context.assets.image(path)` selects the image output for an input. It reports an error if there is no image or more than one matching image.

```html
<img src={context.assets.image("resources/media/lake.webp")} alt="A canoe on the lake">
```

Use the original input path. Hard-coding the resulting URL makes the page depend on a particular build. See [Images and files](static-site-generator/building-blocks/assets-images-files) for Markdown and download examples.
