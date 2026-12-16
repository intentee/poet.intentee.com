+++
title = "Write a shortcode"
description = "Create a Note component and use it in both Markdown and a layout."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/building-blocks/index"
+++

We use a shortcode for notes like this one.

<Note>
  Bring a pencil. Ink runs in the rain.
</Note>

## Create the file

Save this component in the [field notes project](static-site-generator/starting-out/create-your-first-page). The name starts with a capital letter so Poet can distinguish it from an HTML tag.

```html label:"shortcodes/Note.rhai"
fn template(context, props, content) {
  component {
    <aside class="note">
      <strong>Note</strong>
      <div>{content}</div>
    </aside>
  }
}
```

We’ll use the word **Note** for the label. On this site we use an [image](static-site-generator/building-blocks/assets-images-files) of a pointing hand instead.

## Use it in Markdown

Add the following block to the body of `content/index.md`. Put the opening and closing tags on separate lines so Poet processes the block as a component. An inline pair of tags can pass through as literal HTML.

```markdown
<Note>
  Bring a pencil. Ink runs in the rain.
</Note>
```

Refresh the page. You should see the label and the sentence together.

## Style the note

Add these rules to your [shared stylesheet](static-site-generator/starting-out/style-your-content) and rebuild the CSS.

```css label:"resources/css/layout-minimal.css"
.note {
  display: flex;
  align-items: flex-start;
  gap: 1rem;
  padding: 1rem;
  background: #f0e9f4;
  border-left: 3px solid #633879;
}

.note > strong {
  color: #633879;
}

.note p {
  margin: 0;
}
```

## Use it in a layout

Add the following inside the `component` block of `LayoutMinimal`, just below the heading. Every page that uses this layout will include the reminder.

```html
<Note>Last entry before sunset.</Note>
```

Both uses refer to the same file. Each call supplies its own child content. The [shortcode reference](static-site-generator/references/shortcodes) describes what else the function receives.
