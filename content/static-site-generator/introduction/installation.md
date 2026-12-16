+++
title = "Install Poet"
description = "Install Poet 0.8.0 with Cargo and verify the command before building your first page."
layout = "LayoutDocumentationPage"
id = "install"
primary_collection = "docs"

[[collection]]
name = "docs"
parent = "static-site-generator/introduction/index"
after = "static-site-generator/introduction/what-is-poet"
+++

We use [Poet 0.8.0](https://crates.io/crates/poet/0.8.0) throughout these guides. Install [Rust and Cargo](https://www.rust-lang.org/tools/install) first. Cargo builds the executable on your machine, so the first installation can take a few minutes.

## Install the CLI

```bash
cargo install poet --version 0.8.0 --locked
poet --version
```

You should see `poet 0.8.0`. If your shell cannot find `poet`, check that Cargo’s binary directory is on your `PATH`. With a standard rustup installation on Unix, that directory is `$HOME/.cargo/bin`.

## Choose a starting point

- [Build a page from scratch](static-site-generator/starting-out/create-your-first-page) with the Poet binary and a text editor. This is the shortest path to your first build.
- [Start from a template](static-site-generator/starting-out/starting-out-with-a-template-project) for bundled CSS, scripts and automatic browser refresh. The template uses Git, GNU Make, Node.js and npm.

Run `poet --help` to list commands. Use `poet watch --help` to inspect the local server options.
