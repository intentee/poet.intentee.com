#!/usr/bin/env node

import { jarmuz } from "jarmuz";

jarmuz({
  once: false,
  pipeline: ["poet-watch", "tcm", "tsc", "esbuild-development"],
  watch: ["resources", "src"],
}).decide(function ({ initial, matches, schedule }) {
  switch (true) {
    case initial:
      schedule("poet-watch");
      return;
    case matches("resources/**/*.{ts,tsx}"):
      schedule("tsc");
      break;
    case matches("resources/ts/**/*.css"):
      schedule("tcm");
    case matches("resources/**/*.{avif,css,gif,mjs,png,svg,webm,webp}"):
      schedule("esbuild-development");
      return;
  }
});
