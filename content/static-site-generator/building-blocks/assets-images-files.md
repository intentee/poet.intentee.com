+++
title = "Images and files"
description = "Use bundled images in Markdown and link to files from reusable components."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/starting-out/index"
after = "static-site-generator/starting-out/organize-your-pages-as-collections"
+++

Let’s add a picture of the lake. Save a WebP image as `resources/media/lake.webp`. If you’re using our template, run `make watch` to pick it up.

If you’re using the [custom esbuild example](static-site-generator/references/where-to-put-css-js-assets), include the image alongside the stylesheet when you generate the manifest.

```bash
npx esbuild resources/css/layout-minimal.css resources/media/lake.webp --bundle --loader:.webp=file --outdir=assets --metafile=esbuild-meta.json
```

## Add a picture

Use the source path, even if esbuild gives the output a different name. The text between the brackets describes the image.

```markdown
[A view of the lake](https://intentee.com/)

![A canoe at the foot of the mountains](resources/media/lake.webp)
```

The first line links to another website. The second displays your local picture.

## Control the HTML

For an image with explicit dimensions, use the asset manager. Replace the dimensions with the actual pixel size of your file.

```html
<img
  src={context.assets.file("resources/media/lake.webp")}
  width="800" height="320"
  alt="A canoe at the foot of the mountains"
/>
```

For a download link, use the same lookup in an `href`. For the next example, place an archive at `resources/media/notes.zip`. The preset picks it up automatically. With the custom build, add `resources/media/notes.zip --loader:.zip=file` to the same esbuild command.

```html
<a href={context.assets.file("resources/media/notes.zip")}>Download the notes</a>
```

If a lookup fails, check whether the source file is present in `esbuild-meta.json`. See the [asset manager reference](static-site-generator/references/managing-assets) for the distinction between URLs and generated tags.
