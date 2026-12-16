+++
title = "Add another page"
description = "Reuse the first layout and link two Markdown files together."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/introduction/index"
after = "static-site-generator/starting-out/create-your-first-page"
+++

Let’s add an About page to the [field notes site](static-site-generator/starting-out/create-your-first-page). We’ll start with the layout you already have. Then we’ll add a byline to the About page and leave the home page as it is.

## Add an About page

```markdown label:"content/about.md"
+++
title = "About the author"
description = "Who keeps the field notes?"
layout = "LayoutMinimal"
+++

I visit the lake before breakfast.

[Read the field notes](index)
```

Append this link to the body of `content/index.md`.

```markdown
[About the author](about)
```

Refresh the home page and follow the link. At `/about/` you should see **About the author** in the tab and the heading. The link back targets `index`, the home page’s name relative to `content/`.

## Give one page a different layout

For a byline on the About page only, create a second layout.

```html label:"shortcodes/PageAbout.rhai"
fn template(context, props, content) {
  component {
    <LayoutMinimal>
      <article>{content}</article>
      <footer>Written by the lake.</footer>
    </LayoutMinimal>
  }
}
```

Change `layout` to `"PageAbout"` in `content/about.md`. The outer layout still supplies the document and heading. Its `{content}` now receives the article and footer together. Check that the home page has no byline.
