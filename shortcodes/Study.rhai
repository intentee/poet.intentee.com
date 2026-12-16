fn template(context, props, content) {
  let dir = "resources/media/press/";
  let small = context.assets.file(dir + "desk-640.webp");
  let large = context.assets.file(dir + "desk-1200.webp");
  component {
    <div class="study">
      <img class="desk" width="1200" height="832" fetchpriority="high"
        src={small} srcset={`${small} 640w, ${large} 1200w`}
        sizes="(max-width: 800px) 94vw, (max-width: 1350px) 46vw, 620px"
        alt="A typewriter and a stack of papers under a desk lamp." />
      <img class="painting" src={context.assets.file(dir + "zug.webp")} alt="The Lake of Zug by J. M. W. Turner." width="760" height="495" />
      <img class="manuscript" src={context.assets.file(dir + "manuscript.webp")} alt="" width="1000" height="1356" />
      <button class="editor" type="button" aria-label="Ask for approval" aria-pressed="false" disabled>
        <img src={context.assets.file(dir + "cat.webp")} width="825" height="756" alt="Our black cat looking down at the manuscript." />
      </button>
      <span class="stamp" aria-live="polite"></span>
    </div>
  }
}
