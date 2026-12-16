+++
title = "Deploy to GitHub Pages"
description = "Publish the field notes example with a GitHub Actions workflow and the correct site URL."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/deployments/index"
after = "static-site-generator/deployments/generating-static-pages"
+++

This workflow publishes the [two-file example](static-site-generator/starting-out/create-your-first-page) from the root of a GitHub repository. It deploys static files. GitHub Pages cannot run Poet’s MCP server.

## Configure Pages

Push the project to the `main` branch. In the repository settings, open **Pages** and select **GitHub Actions** as the source. Save the workflow below as `.github/workflows/pages.yml`.

```yaml label:".github/workflows/pages.yml"
name: Publish field notes
on:
  push:
    branches: [main]
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

jobs:
  publish:
    runs-on: ubuntu-latest
    environment:
      name: github-pages
      url: ${{ steps.deploy.outputs.page_url }}
    steps:
      - uses: actions/checkout@v4
      - id: pages
        uses: actions/configure-pages@v5
      - uses: taiki-e/cache-cargo-install-action@v2
        with:
          tool: poet@0.8.0
      - name: Generate the site
        env:
          BASE_URL: ${{ steps.pages.outputs.base_url }}
        run: poet make static-pages . --output-directory public --public-path "${BASE_URL%/}/"
      - uses: actions/upload-pages-artifact@v3
        with:
          path: ./public
      - id: deploy
        uses: actions/deploy-pages@v4
```

## Verify the published URL

Commit the workflow and check its run in **Actions**. Open the deployment link. You should see **Field notes**. If you added the About page, follow the link and check that you can get back to the home page. The Pages step supplies the site address, including the repository name for project sites. The shell expression ensures exactly one trailing slash for the usual Pages URLs.

## Adapt the build for assets

For a project with a bundler, install Node.js and dependencies and run the [asset build](static-site-generator/references/where-to-put-css-js-assets) before generating HTML. Make sure the bundler’s public path also includes any project prefix. A path beginning with `/assets/` points to the domain root.

We publish this documentation at the root of `poet.intentee.com`. We set up Node.js and run `make check`. The preset uses `/assets/` inside bundled CSS, so changing `PUBLIC_PATH` alone won’t move the site under a repository prefix. See the [site workflow](https://github.com/intentee/poet.intentee.com/blob/main/.github/workflows/deploy.yml) for the complete build.
