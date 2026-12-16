+++
title = "What is Poet?"
description = "Build a site from Markdown, check links between pages and connect your project’s coding assistant to the same files over MCP."
layout = "LayoutDocumentationPage"
id = "static-site-generator-initial-page"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/introduction/index"
+++

Poet is an open-source static site generator written in Rust. It turns Markdown into HTML you can serve on any static host. As it builds the site, Poet checks [internal links](static-site-generator/building-blocks/internal-links), document IDs and the references that put your pages in order.

Two guides can link to each other correctly and still give readers different instructions. You can [connect your coding assistant to Poet](#mcp) and ask it to compare the guides with each other and with the code in your project.

We use Poet to build the documentation you’re reading. We also use it for [Intentee](https://intentee.com/), [Paddler](https://paddler.intentee.com/) and [Mist](https://mist.intentee.com/).

## How does it work?

Let’s say you’d like to publish some notes from a trip to the lake. Here’s the first page we’ll build together.

```markdown label:"content/index.md"
+++
title = "Field notes"
description = "Observations from the lake."
layout = "LayoutMinimal"
+++

The lake was **perfectly still** at dawn.
```

We call the part between the `+++` lines **front matter**. In this example, `layout` tells Poet to use `shortcodes/LayoutMinimal.rhai`. Poet renders the Markdown below the front matter and passes the result to that layout.

A layout is a **shortcode**. You can also use shortcodes inside a page, for example to add a note or an interactive demo.

## Where do I start?

[Install Poet](#install), then [build this page from scratch](static-site-generator/starting-out/create-your-first-page). If you prefer a project with an asset pipeline, [start with a template](static-site-generator/starting-out/starting-out-with-a-template-project).

## Can I use Poet with my AI assistant?

Yes. Run `poet watch .` to start the built-in Model Context Protocol (MCP) server. Your assistant can then search and read the Markdown you’re editing. [Try comparing two pages](#mcp) that disagree about a default port.
