fn menu_item(context, node, level, nested) {
  let page = node.reference;
  let title = page.front_matter.title;
  component {
    <div class="branch">
      {if !page.front_matter.render {
        component { <strong>{title}</strong> }
      } else if context.is_current_page(page.basename) {
        component { <a href={page.canonical_link} aria-current="page" class="current">{title}</a> }
      } else {
        component { <a href={page.canonical_link}>{title}</a> }
      }}
      {nested}
    </div>
  }
}

fn section_link(heading) {
  component { <a href={"#" + heading.id}>{heading.content}</a> }
}

fn template(context, props, content) {
  context.assets.add("resources/css/layout-documentation-page.css");
  let tree = context.primary_collection.hierarchy;
  let prev = tree.before(context.reference.basename);
  let next = tree.after(context.reference.basename);
  let sections = context.table_of_contents.headings.filter(|h| h.depth == 2);
  component {
    <LayoutMinimal always_show_cat={"always_show_cat" in props && props.always_show_cat}>
      <div class="docs wrap">
        <nav class="chapters" aria-label="Documentation">
          <input type="checkbox" id="browse" aria-controls="chapters">
          <label for="browse">Browse documentation</label>
          <div class="tree" id="chapters">
            {render_hierarchy(tree, menu_item.curry(context))}
          </div>
        </nav>
        <div class="contents">
          {if !sections.is_empty() {
            component {
              <nav aria-label="On this page">
                <strong>On this page</strong>
                {sections.map(section_link)}
              </nav>
            }
          }}
        </div>
        <article>
          <div class="prose">
            <h1>{context.front_matter.title}</h1>
            {content}
          </div>
          <nav class="pager" aria-label="Reading order">
            {if has(prev) {
              component { <a rel="prev" href={prev.canonical_link}><small>← Previous</small>{prev.front_matter.title}</a> }
            }}
            {if has(next) {
              component { <a rel="next" href={next.canonical_link}><small>Next →</small>{next.front_matter.title}</a> }
            }}
          </nav>
        </article>
      </div>
    </LayoutMinimal>
  }
}
