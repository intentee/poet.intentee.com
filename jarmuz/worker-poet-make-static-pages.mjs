import { spawner } from "jarmuz/job-types";

spawner(function ({ baseDirectory, command }) {
  const publicPath = process.env.PUBLIC_PATH || "https://poet.intentee.com/";
  return command(
    `poet make static-pages ${baseDirectory} --public-path ${publicPath} --output-directory public`,
  );
});
