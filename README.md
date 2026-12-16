# Poet’s website

We use [Poet](https://github.com/intentee/poet) to build [poet.intentee.com](https://poet.intentee.com/). You’ll need Rust and Cargo, Node.js 24 with npm, GNU Make and Python 3.11 or later for the checks.

```sh
cargo install poet --version 0.8.0 --locked
npm ci
make watch
```

Open `http://127.0.0.1:8050/`. Edit a page in `content/` or a component in `shortcodes/`. The development build also watches the assets in `resources/`. Press Ctrl+C to stop the server.

## Check the site

```sh
make check
```

This builds the production assets, runs `poet make static-pages`, stages the GitHub Pages error page and checks the links, front matter and field notes tutorial. For a local preview of the static files, run the following commands.

```sh
make public PUBLIC_PATH=http://127.0.0.1:8080/
python3 -m http.server 8080 --bind 127.0.0.1 --directory public
```

We publish at the domain root. The asset preset uses `/assets/` inside bundles. The static output contains no running MCP server. See [Connect an AI assistant](content/ai-assistants/connect.md) to try it with the development server.

## Contributing

Write instructions for the engineer following along. Use “you” for what the reader does and “we” for choices we made. Keep the field notes example consistent and say what the reader should see after each step.

See [Artwork](ARTWORK.md) for the photographs, source credits and layout of the collage.
