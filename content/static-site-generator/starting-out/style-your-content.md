+++
title = "Style your pages"
description = "Add shared CSS to a layout and decide when to bring in an asset pipeline."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/introduction/index"
after = "static-site-generator/starting-out/add-more-pages"
+++

We use `LayoutMinimal` for [both pages](static-site-generator/starting-out/add-more-pages). Let’s give them the same margins and limit the length of each line.

## Write the stylesheet

Create the `resources/css` directory in your project and save this file there.

```css label:"resources/css/layout-minimal.css"
body {
  max-width: 64ch;
  margin: 3rem auto;
  padding: 0 1rem;
  font-family: system-ui, sans-serif;
  line-height: 1.6;
}
```

## Build the stylesheet

If you’re following along from scratch, you’ll need Node.js and npm for this step. Stop `poet watch .` with Ctrl+C. From the project root, install esbuild and run it once.

```bash
npm install --save-dev esbuild
npx esbuild resources/css/layout-minimal.css --bundle --outdir=assets --metafile=esbuild-meta.json
```

This creates the stylesheet in `assets/` and a file called `esbuild-meta.json`. Poet reads that file to find the stylesheet. Run the second command again whenever you change the CSS.

If you started from a [template](static-site-generator/starting-out/starting-out-with-a-template-project), `make watch` already runs esbuild for you.

## Load it in the layout

Open `shortcodes/LayoutMinimal.rhai`. Register the stylesheet at the start of `template`, before the `component` block.

```html
context.assets.add("resources/css/layout-minimal.css");
```

Inside `&lt;head&gt;`, just below the title, insert the tags for the registered assets.

```html
{context.assets.render()}
```

You can see both lines together in the [complete layout](static-site-generator/references/managing-assets). If your template already includes them, keep just one copy.

Start `poet watch .` again, or use `make watch` in a template. Open the home page and the About page. Both should have a centered column of text with the same margins. If the styles are missing, check the [asset paths](static-site-generator/references/where-to-put-css-js-assets).
