+++
title = "Start with a template (optional)"
description = "Choose a starter and run Poet alongside the template’s asset build."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/introduction/index"
after = "static-site-generator/starting-out/style-your-content"
+++

If you’ve been following along with the field notes, you can [keep working on that project](static-site-generator/building-blocks/code-blocks). If you’d rather start with CSS and live reload set up for you, try one of our templates.

## Choose a project

The [minimal template](https://github.com/intentee/poet-template-minimal) gives you a layout and a build pipeline. The [documentation template](https://github.com/intentee/poet-template-docs) adds examples of collections and navigation. Choose **Use this template** on GitHub to create your own repository, then clone it.

You can also try the minimal starter locally without creating a repository.

```bash
git clone https://github.com/intentee/poet-template-minimal.git field-notes
cd field-notes
```

## Preview the site

If you’re already running `poet watch .`, stop it with Ctrl+C to free up port 8050. With [Poet installed](#install), check that GNU Make, Node.js and npm are available. Run this from the directory containing the Makefile.

```bash
make watch
```

Wait for the asset build to finish and open `http://127.0.0.1:8050/`. Edit the title in `content/index.md` and check the browser tab. If the project uses a different address, follow the server log.

## Know which process to run

The template’s Make target coordinates asset compilation and Poet. Running `poet watch .` alone rebuilds pages from content and shortcodes but does not run esbuild. If you see an asset error, check the asset build and [entry point names](static-site-generator/references/where-to-put-css-js-assets).

Press Ctrl+C before switching projects. For the rest of these guides we’ll use the [field notes project](static-site-generator/starting-out/create-your-first-page).
