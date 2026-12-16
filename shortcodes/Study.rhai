fn template(context, props, content) {
  let desk = context.assets.file("resources/media/press/desk-592.avif");
  let deskMedium = context.assets.file("resources/media/press/desk-920.avif");
  let deskLarge = context.assets.file("resources/media/press/desk-1200.avif");
  let painting = context.assets.file("resources/media/press/zug-352.avif");
  let paintingLarge = context.assets.file("resources/media/press/zug-760.avif");
  let paper = context.assets.file("resources/media/press/manuscript-464.avif");
  let paperLarge = context.assets.file("resources/media/press/manuscript-1000.avif");
  let cat = context.assets.file("resources/media/press/cat-352.avif");
  let catLarge = context.assets.file("resources/media/press/cat-825.avif");
  component {
    <div class="study">
      <img class="desk" width="1200" height="832" fetchpriority="high"
        src={desk} srcset={`${desk} 592w, ${deskMedium} 920w, ${deskLarge} 1200w`}
        sizes="(max-width: 800px) min(80vw, 492px), min(43vw, 565px)"
        alt="A typewriter and a stack of papers under a desk lamp." />
      <img class="painting" width="760" height="495"
        src={painting} srcset={`${painting} 352w, ${paintingLarge} 760w`}
        sizes="(max-width: 800px) min(47vw, 287px), min(25vw, 330px)"
        alt="The Lake of Zug by J. M. W. Turner." />
      <img class="manuscript" width="1000" height="239"
        src={paper} srcset={`${paper} 464w, ${paperLarge} 1000w`}
        sizes="(max-width: 800px) min(60vw, 369px), min(32vw, 424px)" alt="" />
      <div class="portrait">
        <img width="825" height="756"
          src={cat} srcset={`${cat} 352w, ${catLarge} 825w`}
          sizes="(max-width: 800px) min(47.2vw, 292px), min(25.2vw, 336px)"
          alt="Our black cat looking down at the manuscript." />
      </div>
    </div>
  }
}
