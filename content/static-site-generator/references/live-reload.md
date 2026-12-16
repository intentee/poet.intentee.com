+++
title = "Live reload"
description = "Refresh the browser after a successful development build and preserve selected elements."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/references/index"
after = "static-site-generator/references/managing-assets"
+++

The `poet watch` server rebuilds your pages. Automatic browser updates also need a client script. With the [Jarmuz preset](static-site-generator/references/where-to-put-css-js-assets) installed, create this script.

```js label:"resources/ts/global-live-reload.mjs"
import { liveReload } from "jarmuz-preset-poet/live-reload";

liveReload(({ morphDocument, updatedHTMLWithoutDoctype }) => {
  morphDocument(updatedHTMLWithoutDoctype);
});
```

## Load the script while watching

Put this condition inside the layout’s `template` function, before the `component` block. The layout must also include `{context.assets.render()}` in the head.

```html
if context.is_watching {
  context.assets.add("resources/ts/global-live-reload.mjs");
}
```

Run `make watch` in a template project. Edit a sentence and save. The browser should display the change without a manual refresh. If a template already loads a client, keep just one. In a static build, `context.is_watching` is false.

## Keep an element in place

The preset’s `morphDocument` skips an existing element marked `data-poet-permanent`. Give the element a stable position in the markup. This can preserve a playing video during a text edit.

```html
<video controls data-poet-permanent>
  <source src={context.assets.file("resources/media/cat.webm")} type="video/webm">
</video>
```

The attribute is interpreted by the client script. A full browser refresh still replaces the document. For controls that need to run again after an update, listen for `poet:live-reloaded` on `document`.
