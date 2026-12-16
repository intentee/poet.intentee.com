fn template(context, props, content) {
  component {
    <div class="showcase">
      <a href="https://intentee.com/">
        <img loading="lazy" width="800" height="320" src={context.assets.file("resources/media/press/intentee.webp")} alt="" />
        Intentee ↗
      </a>
      <a href="https://paddler.intentee.com/">
        <img loading="lazy" width="800" height="731" src={context.assets.file("resources/media/press/paddler.webp")} alt="" />
        Paddler ↗
      </a>
      <a href="https://mist.intentee.com/">
        <img loading="lazy" width="800" height="320" src={context.assets.file("resources/media/press/mist.webp")} alt="" />
        Mist ↗
      </a>
    </div>
  }
}
