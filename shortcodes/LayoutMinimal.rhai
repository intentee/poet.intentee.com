fn template(context, props, content) {
  context.assets.add("resources/css/layout-minimal.css");
  let title = context.front_matter.title + " · Poet";
  let icon = context.assets.file("resources/media/favicon.svg");
  component {
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>{title}</title>
        <meta name="description" content={context.front_matter.description}>
        <link rel="canonical" href={context.reference.canonical_link}>
        <link rel="icon" href={icon}>
        <meta name="theme-color" content="#fffcf6">
        <meta property="og:type" content="website">
        <meta property="og:title" content={title}>
        <meta property="og:url" content={context.reference.canonical_link}>
        <meta property="og:description" content={context.front_matter.description}>
        <meta property="og:image" content={context.assets.file("resources/media/press/share.webp")}>
        <meta property="og:image:type" content="image/webp">
        <meta property="og:image:width" content="1200">
        <meta property="og:image:height" content="630">
        <meta property="og:image:alt" content="A black cat beside a typewriter, a manuscript and a print of Turner’s Lake of Zug.">
        <meta name="twitter:card" content="summary_large_image">
        {if context.is_current_page("404") {
          component { <meta name="robots" content="noindex"> }
        }}
        {context.assets.render()}
      </head>
      <body>
        <a class="skip" href="#main">Skip to content</a>
        <header class="masthead">
          <nav class="wrap" aria-label="Main">
            <a class="wordmark" href={context.link_to("index")}>
              <img src={icon} width="40" height="40" alt="">Poet
            </a>
            <a href={context.link_to("#static-site-generator-initial-page")}>Docs</a>
            <a href={context.link_to("#mcp")}>MCP</a>
            <a href="https://github.com/intentee/poet" class="github">
              <img src={context.assets.file("resources/media/logo-github.svg")} width="19" height="19" alt="">GitHub <span aria-hidden="true">↗</span>
            </a>
          </nav>
        </header>
        <main id="main">
          {content}
          {if "always_show_cat" in props && props.always_show_cat {
            component {
              <video class="page-cat" controls muted playsinline preload="none" width="640" height="360"
                aria-label="A black cat looking around"
                poster={context.assets.file("resources/media/press/portrait.webp")}>
                <source src={context.assets.file("resources/media/cat.webm")} type="video/webm">
              </video>
            }
          }}
        </main>
        <footer class="wrap colophon">
          <span>Made with ❤️ by <a href="https://intentee.com/">Intentee</a> and contributors.</span>
          <div class="elsewhere">
            <a href="https://discord.gg/92x3Z8a4gj">Discord</a>
            <a href="https://github.com/intentee/poet">GitHub</a>
            <a href="https://bsky.app/profile/intentee.bsky.social">Bluesky</a>
            <a href="https://www.linkedin.com/company/intentee">LinkedIn</a>
            <a href="https://x.com/intentee">X</a>
            <a href="https://www.youtube.com/@intentee">YouTube</a>
          </div>
        </footer>
      </body>
    </html>
  }
}
