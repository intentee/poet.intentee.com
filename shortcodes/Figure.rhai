fn template(context, props, content) {
  let src = context.assets.file(props.src);
  component {
    <figure>
      <a href={src}><img alt={props.alt} src={src} width={props.width} height={props.height} loading="lazy"></a>
      <figcaption>{props.alt}</figcaption>
    </figure>
  }
}
