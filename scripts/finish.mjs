import { copyFile, readFile, writeFile } from "node:fs/promises";

// GitHub Pages serves the root file even for deeply nested missing URLs.
await copyFile("public/404/index.html", "public/404.html");

const review = String.raw`<!--
    /\_/\
   ( o.o )
    > ^ <
-->`;
const home = await readFile("public/index.html", "utf8");
await writeFile(
  "public/index.html",
  home.replace("</body>", review + "</body>"),
);

for (const family of [
  "@fontsource/instrument-serif",
  "@fontsource-variable/inter",
  "@fontsource-variable/noto-sans-mono",
]) {
  await copyFile(
    `node_modules/${family}/LICENSE`,
    `public/${family.split("/")[1]}-license.txt`,
  );
}
