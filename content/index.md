+++
title = "Keep your documentation consistent"
description = "Poet builds your docs from Markdown and checks internal links. Its MCP server lets your coding assistant search the same files for conflicting instructions."
layout = "PageHomepage"
+++

<section class="hero">
<div class="intro">

# Keep your docs *consistent.*

Poet turns Markdown files into a documentation site. It checks for broken links between pages as you write.

Its built-in MCP server lets your coding assistant search and read your docs. You can ask it to find conflicting instructions or outdated examples.

<div class="actions">

[Install Poet →](#install)
[Connect via MCP →](#mcp)

</div>

</div>
<Study />
</section>

<section class="chapter">
<div>

## Which port does the server use?

The setup guide says the default port is `8080`. The reference says `8000`. The link between the two pages works, so the site builds just fine.

To find mistakes like this, run `poet watch .` in your Poet project. Add the server URL to your coding assistant’s MCP settings and select Streamable HTTP.

[Try it with two sample pages →](#mcp)

</div>
<div class="example">

```txt label:"MCP server URL · Streamable HTTP"
http://127.0.0.1:8050/mcp/streamable
```

<div class="preview">

Ask your assistant to check both pages.

> Which port does each guide say the server uses by default? Show me the lines that disagree.

If your assistant can read the code too, ask it to show you where the server sets the default.

</div>
</div>
</section>

<section class="chapter">
<div>

## Move a page without breaking links

We gave our [installation guide](#install) the ID `install`. We can rename the file or move it to another directory and the links to `#install` will still work.

Each time you build the site, Poet checks internal links, duplicate IDs and references to other pages in the navigation.

[How internal links work →](static-site-generator/building-blocks/internal-links)

</div>
<div class="example">

```markdown label:"Link to a page by its ID"
[Installation](#install)
```

<div class="preview">

If we delete the guide and leave this link in place, the build fails.

```txt label:"Build error"
Document with id does not exist: #install
```

</div>
</div>
</section>

<section class="chapter">
<div>

## Reuse components across pages

In Poet, we call reusable components **shortcodes**. You write them in Rhai and use them in Markdown or in a page layout.

We use the same `Note` component here and in the docs. Each page supplies its own text. When we change `Note.rhai`, the next build updates every page that uses it.

[Build your first page →](static-site-generator/starting-out/create-your-first-page)

[Write a shortcode →](static-site-generator/building-blocks/repeatable-components)

</div>
<div class="example">

```markdown label:"Markdown"
<Note>
  Bring a pencil. Ink runs in the rain.
</Note>
```

<div class="preview">

<Note>
  Bring a pencil. Ink runs in the rain.
</Note>

</div>
</div>
</section>

<section class="editions">

## Sites we build with Poet

Poet is our open-source static site generator, written in Rust. We use it for this site and the three below. You can [publish the HTML](static-site-generator/deployments/generating-static-pages) on any static host and run the MCP server on your own machine.

<Showcase />

If you’ve built a site with Poet, [send us a link on Discord](https://discord.gg/92x3Z8a4gj). We’d love to see how you’ve organized your docs.
</section>
