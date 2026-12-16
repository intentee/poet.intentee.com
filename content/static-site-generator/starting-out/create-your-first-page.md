+++
title = "Create your first page"
description = "Build a working site with one Markdown document and one Rhai layout."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/introduction/index"
after = "static-site-generator/introduction/installation"
+++

Let’s build a site from scratch. You’ll need [Poet](#install), a text editor and an empty directory. We’ll write one Markdown file and one layout.

Open a terminal in the empty directory. We’ll use a Unix shell for the commands in this guide.

```bash
mkdir -p content shortcodes
```

## Write the page

Create `content/index.md`. Poet uses this file for the home page. The three required fields sit between lines of three plus signs. Everything after the closing line is the page body.

```markdown label:"content/index.md"
+++
title = "Field notes"
description = "Observations from the lake."
layout = "LayoutMinimal"
+++

The lake was **perfectly still** at dawn.
```

## Create the layout

We chose `LayoutMinimal` as the layout, so Poet looks for `shortcodes/LayoutMinimal.rhai`. Create that file and add the following function.

```html label:"shortcodes/LayoutMinimal.rhai"
fn template(context, props, content) {
  component {
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>{context.front_matter.title}</title>
        <meta name="description" content={context.front_matter.description}>
      </head>
      <body>
        <h1>{context.front_matter.title}</h1>
        {content}
      </body>
    </html>
  }
}
```

The layout prints the title twice, once in the browser tab and once in the heading. The `{content}` expression inserts the rendered body, including the bold words.

## Check the result

Run the following command from the directory containing `content` and `shortcodes`.

```bash
poet watch .
```

Open `http://127.0.0.1:8050/`. You should see the heading **Field notes** above the sentence “The lake was **perfectly still** at dawn.”

Change `dawn` to `dusk` and save the file. Refresh the page to see the change. We haven’t added a [live reload script](static-site-generator/references/live-reload) yet. Change it back to `dawn` and save it for the next example.

If the page doesn’t load, check the terminal for a missing field or a layout name that doesn’t match the file. Keep the server running for the [next page](static-site-generator/starting-out/add-more-pages). Press Ctrl+C when you’re finished.
