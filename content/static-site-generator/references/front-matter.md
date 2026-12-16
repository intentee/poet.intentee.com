+++
title = "Front matter"
description = "Look up required Markdown metadata, optional fields and collection placement."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/references/index"
+++

Start each Markdown file with [TOML](https://toml.io/) between two `+++` lines. This is a complete header.

```markdown
+++
title = "Field notes"
description = "Observations from the lake."
layout = "LayoutMinimal"
+++
```

## Required fields

- `title` is a string. The layout decides where to display it, such as the browser tab and main heading.
- `description` is a string used for search results and available for the layout’s description meta tag.
- `layout` names the shortcode that renders the page, without the `.rhai` extension.

These fields are also required for unpublished collection headings. Unknown top-level fields cause a parse error. Put custom values under `[props]`.

## Optional fields

- `id` gives the page a unique string identifier. Use `#` before the ID in [links](static-site-generator/building-blocks/internal-links), and omit it in the declaration.
- `render` defaults to `true`. Set it to `false` to keep a page in the collection tree without generating HTML or an MCP resource.
- `primary_collection` selects a collection by name for layouts that read `context.primary_collection` on pages in multiple collections.
- `authors` lists author identifiers for a project with author records.
- `last_updated_at` supplies the page’s update time. Use a UTC timestamp such as `"2026-01-15T12:00:00Z"`.
- `[props]` holds values passed to the [page layout](static-site-generator/references/using-props).

## Collection tables

Repeat `[[collection]]` once for each collection. Each table needs a `name`. The optional `parent` and `after` values are document paths without the `content/` prefix or extension.

```markdown
+++
title = "About the author"
description = "Who keeps the field notes?"
layout = "LayoutMinimal"
id = "author"

[props]
show_byline = true

[[collection]]
name = "journal"
parent = "notebook"
after = "index"
+++
```

Declare top-level fields before the first table. This example depends on the [Notebook heading and home page](static-site-generator/starting-out/organize-your-pages-as-collections).
