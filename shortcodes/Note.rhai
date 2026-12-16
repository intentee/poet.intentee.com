fn template(context, props, content) {
  component {
    <aside class="note">
      <img src={context.assets.file("resources/media/press/hand.webp")}
        width="46" height="26" alt="Note" loading="lazy">
      <div>{content}</div>
    </aside>
  }
}
