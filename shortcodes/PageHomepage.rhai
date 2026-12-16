fn template(context, props, content) {
  context.assets.add("resources/css/page-homepage.css");
  component {
    <LayoutMinimal>
      <div class="wrap homepage">{content}</div>
    </LayoutMinimal>
  }
}
