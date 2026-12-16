fn project(title, url, small, large) {
  component {
    <a href={url}>
      <img loading="lazy" width="824" height="500" alt=""
        src={small} srcset={`${small} 412w, ${large} 824w`}
        sizes="(max-width: 570px) 90vw, min(29vw, 379px)" />
      {title} <span aria-hidden="true">↗</span>
    </a>
  }
}

fn template(context, props, content) {
  component {
    <div class="showcase">
      {project(
        "Intentee", "https://intentee.com/",
        context.assets.file("resources/media/press/intentee-412.avif"),
        context.assets.file("resources/media/press/intentee-824.avif")
      )}
      {project(
        "Paddler", "https://paddler.intentee.com/",
        context.assets.file("resources/media/press/paddler-412.avif"),
        context.assets.file("resources/media/press/paddler-824.avif")
      )}
      {project(
        "Mist", "https://mist.intentee.com/",
        context.assets.file("resources/media/press/mist-412.avif"),
        context.assets.file("resources/media/press/mist-824.avif")
      )}
    </div>
  }
}
