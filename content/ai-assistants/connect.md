+++
title = "Connect an AI assistant"
description = "Connect your project to Poet’s MCP server and ask your coding assistant to compare two guides."
layout = "LayoutDocumentationPage"
id = "mcp"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "ai-assistants/index"
+++

We’ll use two pages that disagree about a server’s default port. Poet lets your coding assistant find and read both pages through the Model Context Protocol (MCP). The assistant compares them. You can try this locally before publishing the site.

## Start the server

Use an existing Poet project or [build your first page](static-site-generator/starting-out/create-your-first-page) to get a working layout. In the directory containing `content/` and `shortcodes/`, run the following command and leave it running.

```bash
poet watch .
```

Open `http://127.0.0.1:8050/` in a browser to check the build. If you already have `make watch` running with Poet on that port, use the existing server.

## Connect a client

Open the MCP settings for the project where you use your coding assistant. Add a server named `poet`, select Streamable HTTP and enter this URL.

```txt
http://127.0.0.1:8050/mcp/streamable
```

Your client needs to reach that address, call the `search` tool and read MCP resources. The project you’re working on and the documentation can live in separate directories.

## Cross-check two pages

In the [field notes project](static-site-generator/starting-out/create-your-first-page), add these two files. If you use your own project, choose a layout that exists there. The ports in this example belong to a fictional application.

```markdown label:"content/setup.md"
+++
title = "Setup guide"
description = "Start the server."
layout = "LayoutMinimal"
+++

The server listens on port 8080 by default.

[Server reference](server)
```

```markdown label:"content/server.md"
+++
title = "Server reference"
description = "Server configuration."
layout = "LayoutMinimal"
+++

The default port is 8000.
```

Both pages should build. The link in the setup guide points to an existing page. Now ask your assistant a question.

> Search the docs for “port”. Open the setup guide and the server reference. What default port does each page give? Quote the lines that disagree.

Look for `8080` in the setup guide and `8000` in the reference. The two pages alone can’t tell you which value is correct. In a real project, if your assistant can read the code, ask it to find where the server sets the default and cite that line too.

Change `8080` to `8000` in the example, save the file and wait for a successful rebuild. Ask the same question again. Both answers should now be `8000`.

## Inspect the search results

If your client has a tool inspector, call `search` with these arguments.

```json
{"query": "port"}
```

Look for `poet://content/setup` and `poet://content/server`. Pass each URI to `resources/read` to retrieve the Markdown, including its front matter. Poet indexes pages enabled for rendering. Text that only appears in a layout won’t be in the Markdown.

## If the connection fails

Check the address in the terminal and make sure you selected Streamable HTTP. Poet 0.8.0 uses MCP protocol version `2025-11-25`. If you’re writing your own client, send `notifications/initialized` without a `params` field. This release rejects an empty object there.

## What happens after publishing?

Stopping `poet watch` stops the endpoint. Deploying [static files](static-site-generator/deployments/generating-static-pages) to GitHub Pages does not start a server. For a separate running instance, build an AppDir and use `poet serve` as described in the publishing guide.
