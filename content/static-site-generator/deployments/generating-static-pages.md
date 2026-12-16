+++
title = "Publish a site"
description = "Generate static HTML for a web host or serve a packaged site with MCP."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/deployments/index"
+++

A static host needs only the finished files. To serve the same content to an MCP client, keep a Poet process running as well.

## Generate HTML

From the [field notes project](static-site-generator/starting-out/create-your-first-page), run this command. Replace the example address with the URL where visitors will find your site.

```bash
poet make static-pages . --output-directory public --public-path "https://example.com/"
```

The dot selects the project in the current directory. Poet writes `public/index.html` and, if you added the About page, `public/about/index.html`. Upload the **contents** of `public/` to your host. Use a fresh output directory for releases so old files cannot survive a page removal.

The public path must include the final slash and any project prefix, such as `https://example.com/notes/`. Open the generated HTML and check a link before uploading. You can also add `--sitemap` to generate a sitemap.

## Include assets

If the layout uses `context.assets`, run your asset build first. Poet reads `esbuild-meta.json` and copies the bundled assets into the output directory. It does not compile CSS or TypeScript itself. For this documentation project, `make public` runs both steps.

For a preview on your machine, generate a separate directory and serve it at the matching address.

```bash
poet make static-pages . --output-directory preview --public-path http://127.0.0.1:8080/
python3 -m http.server 8080 --bind 127.0.0.1 --directory preview
```

## Serve a packaged site with MCP

For local development use [watch mode](#mcp). To run a separate copy on Linux, first build your assets. In Poet 0.8.0 the AppDir command expects `esbuild-meta.json`, even for a site with no bundled assets. Use a project with an asset build, such as this documentation site.

```bash
poet make app-dir . --name notes --title "Field notes" --version 1.0.0 --output-directory build
poet serve build/notes.AppDir --app-name notes --public-path http://127.0.0.1:8070/
```

Use the same name for both commands. The server defaults to `127.0.0.1:8070`. Open the site there or connect a local MCP client to `http://127.0.0.1:8070/mcp/streamable`. Rebuild the package after changing the source.
