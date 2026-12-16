+++
title = "Asset paths"
description = "Find the file names and paths recognized by the Jarmuz preset for Poet."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/references/index"
after = "static-site-generator/references/using-props"
+++

Poet reads an esbuild manifest. Your bundler decides which files are entry points. This documentation uses `jarmuz-preset-poet` 0.13.3.

## Preset entry points

- **Styles** go directly in `resources/css/`. Start the name with `component-`, `fragment-`, `global-`, `layout-` or `page-` and end it with `.css`. For example, `layout-minimal.css` is an entry point.
- **Scripts** go directly in `resources/ts/`, including JavaScript files. Use `controller`, `global` or `worker` followed by a hyphen or underscore. Supported extensions are `.js`, `.mjs`, `.ts` and `.tsx`. One example is `global-site.ts`.
- **Media** can be nested under `resources/media/`. This site uses WebP, AVIF, PNG, SVG and WebM files. The preset also supports ZIP archives.

A file called `styles.css` is not an entry point under this preset. Import it from a recognized entry point or rename it. A script in `resources/js/` also needs a different configuration.

## Use your own build

Start with the [stylesheet from the tutorial](static-site-generator/starting-out/style-your-content). With Node.js and npm installed, run these commands from the project root.

```bash
npm install --save-dev esbuild
npx esbuild resources/css/layout-minimal.css --bundle --outdir=assets --metafile=esbuild-meta.json
```

Now [register and render](static-site-generator/references/managing-assets) the stylesheet. Repeat the esbuild command after changing it. Keep the output and manifest together when building pages.

## Diagnose missing assets

Look for the exact source path in `esbuild-meta.json`. Check spelling and capitalization, then check whether the input produces its own output or belongs to a bundle. Register the entry point, even when the rules you changed live in an imported file.
