+++
title = "Build a navigation menu"
description = "Render a collection tree with non-clickable headings, active links and nested pages."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/building-blocks/index"
after = "static-site-generator/building-blocks/repeatable-components"
+++

The menu you see in these docs comes from a collection. Let’s build a smaller version for the [journal collection](static-site-generator/starting-out/organize-your-pages-as-collections). We’ll show the Notebook heading and a link to each of your two pages.

<Figure
  src="resources/media/collections-navigation/documentation-page-navigation.avif"
  alt="The first section in the documentation menu. The current page has a purple rule and bold text."
  width="267" height="252"
/>

## Create the menu

Save this file next to `LayoutMinimal.rhai`. Each call to `item` receives a node, its depth and its rendered children. The `curry` call supplies the page context as the first argument.

```html label:"shortcodes/Menu.rhai"
fn item(context, node, level, nested) {
  let page = node.reference;
  let title = page.front_matter.title;
  component {
    <div class={`level-${level}`}>
      {if !page.front_matter.render {
        component { <strong>{title}</strong> }
      } else if context.is_current_page(page.basename) {
        component { <a href={page.canonical_link} aria-current="page">{title}</a> }
      } else {
        component { <a href={page.canonical_link}>{title}</a> }
      }}
      {nested}
    </div>
  }
}

fn template(context, props, content) {
  let tree = context.collection("journal").hierarchy;
  component {
    <nav aria-label="Notebook">
      {render_hierarchy(tree, item.curry(context))}
    </nav>
  }
}
```

## Place it in the layout

Insert `&lt;Menu /&gt;` immediately after `&lt;body&gt;` in `LayoutMinimal.rhai`. Refresh both pages. Notebook should appear as a heading, followed by Field notes and About the author. Use `[aria-current="page"]` in CSS to distinguish the active link.

The check for `render` works at every depth. A heading with no output has no destination. Keeping `{nested}` after the conditional preserves deeper branches even when the parent is itself a link.
