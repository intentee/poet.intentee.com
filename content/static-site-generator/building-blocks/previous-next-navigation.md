+++
title = "Previous and next links"
description = "Follow reading order across a collection, skipping unpublished heading pages."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/building-blocks/index"
after = "static-site-generator/building-blocks/table-of-contents"
+++

Use a collection’s hierarchy to find the two published pages on either side of the current one. This is how the links below each article work.

<Figure
  src="resources/media/previous-next-navigation/previous-next-navigation.avif"
  alt="Previous and next links at the end of a guide."
  width="724" height="107"
/>

## Create a pager

This example uses the [journal collection](static-site-generator/starting-out/organize-your-pages-as-collections). Each page that uses the pager needs a primary collection.

```html label:"shortcodes/Pager.rhai"
fn template(context, props, content) {
  let tree = context.primary_collection.hierarchy;
  let name = context.reference.basename;
  let prev = tree.before(name);
  let next = tree.after(name);
  component {
    <nav aria-label="Reading order">
      {if has(prev) {
        component {
          <a rel="prev" href={prev.canonical_link}>
            ← {prev.front_matter.title}
          </a>
        }
      }}
      {if has(next) {
        component {
          <a rel="next" href={next.canonical_link}>
            {next.front_matter.title} →
          </a>
        }
      }}
    </nav>
  }
}
```

## Check both ends

Insert `&lt;Pager /&gt;` just before `&lt;/body&gt;` in `LayoutMinimal.rhai`. Field notes should link forward to About the author. The About page should link back to Field notes.

Poet walks the flattened tree in reading order, skipping entries with `render = false`. The next link can cross a section boundary. At either end, `has` protects the lookup when there is no neighbor.
