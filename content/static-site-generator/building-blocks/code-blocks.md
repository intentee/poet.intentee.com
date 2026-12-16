+++
title = "Code blocks"
description = "Show source code in a page with language hints, labels and syntax highlighting."
layout = "LayoutDocumentationPage"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/starting-out/index"
+++

Put three backticks on a line before and after the code. Include the language after the opening backticks. Poet leaves the code inside the fence as an example, so a reader can see a shortcode without running it.

When you mention an HTML tag in an inline code span, use `&amp;lt;` and `&amp;gt;` for the angle brackets. In a fenced block you can type the tag directly.

## Label a file

Copy this Markdown into the body of a page.

````markdown
```rust label:"src/main.rs"
fn main() {
    println!("Hello, Poet!");
}
```
````

Here is the result on this site.

```rust label:"src/main.rs"
fn main() {
    println!("Hello, Poet!");
}
```

## Style the result

Poet writes a `&lt;pre&gt;` with a nested `&lt;code&gt;`. The language becomes `data-lang` and the quoted label becomes `data-meta-label`. For recognized languages Poet adds spans that your CSS can color. Without a matching syntax, the code still appears as plain text.

```css
pre.code {
  overflow-x: auto;
}

pre.code[data-meta-label]::before {
  display: block;
  content: attr(data-meta-label);
}

pre.code .string {
  color: #633879;
}
```

The copy button is part of this site’s layout. Your site can use the generated HTML without loading any JavaScript.
