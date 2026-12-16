+++
title = "Organize pages into collections"
description = "Group your pages into a menu and control reading order independently of file paths."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/starting-out/index"
after = "static-site-generator/building-blocks/internal-links"
+++

Say you’d like to move a page to a different section of your documentation. With Poet, you can leave the file where it is and keep the same URL. We use **collections** to group pages and decide which one comes next.

Let’s put [both pages](static-site-generator/starting-out/add-more-pages) under a heading called “Notebook”.

## Create a heading

Create `content/notebook.md`. This entry groups the two pages without publishing a third page. It still needs all three required fields.

```markdown label:"content/notebook.md"
+++
title = "Notebook"
description = "Field notes and credits."
layout = "LayoutMinimal"
render = false

[[collection]]
name = "journal"
+++
```

## Place the pages

Add this table at the end of the **front matter** in `content/index.md`, just before the closing `+++`. Keep the existing fields and body.

```txt label:"content/index.md · collection"
[[collection]]
name = "journal"
parent = "notebook"
```

Do the same for `content/about.md`. Use `after` to place it after the home page.

```txt label:"content/about.md · collection"
[[collection]]
name = "journal"
parent = "notebook"
after = "index"
```

Both `parent` and `after` refer to file paths relative to `content/` without extensions. The parent establishes nesting. The ordering constraint places the About page after the home page among its siblings.

## Read the collection

The two pages still look the same. A collection supplies data, and your [layout draws the menu](static-site-generator/building-blocks/collections-navigation).

For pages in a single collection, `context.primary_collection` selects it automatically. If you add another `[[collection]]` table, set `primary_collection = "journal"` above the tables to keep that lookup unambiguous. Use `context.collection("journal")` to select it explicitly.
