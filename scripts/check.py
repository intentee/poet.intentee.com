"""Check the staged site and build the tutorial from its published examples."""

import re
import subprocess
import tomllib
from html.parser import HTMLParser
from pathlib import Path
from shutil import copyfile
from tempfile import TemporaryDirectory
from urllib.parse import urljoin, urlsplit

PUBLIC = Path("public")
DOCS = Path("content/static-site-generator")


class Page(HTMLParser):
    def __init__(self, path):
        super().__init__()
        self.ids = set()
        self.urls = []
        self.headings = 0
        self.canonical = None
        self.path = path
        self.in_code = False
        self.feed(path.read_text())
        self.close()
        assert self.canonical and self.headings == 1, path

    def handle_endtag(self, tag):
        if tag == "code":
            self.in_code = False

    def handle_starttag(self, tag, attributes):
        if self.in_code:
            assert tag == "span", f"Unexpected <{tag}> in a code example on {self.path}"
        if tag == "code":
            self.in_code = True
        attrs = dict(attributes)
        if "id" in attrs:
            assert attrs["id"] not in self.ids, (self.path, attrs["id"])
            self.ids.add(attrs["id"])
        if tag == "h1":
            self.headings += 1
        if attrs.get("rel") == "canonical":
            self.canonical = attrs["href"]
        if tag == "img":
            assert "alt" in attrs, attributes
        for key in ("href", "src", "poster"):
            if key in attrs:
                self.urls.append(attrs[key])
        if "srcset" in attrs:
            self.urls.extend(s.split()[0] for s in attrs["srcset"].split(","))
        if attrs.get("property") == "og:image":
            self.urls.append(attrs["content"])


def check_pages():
    pages = {path: Page(path) for path in PUBLIC.rglob("*.html")}
    home = pages[PUBLIC / "index.html"].canonical
    assert (PUBLIC / "404.html").read_bytes() == (
        PUBLIC / "404/index.html"
    ).read_bytes()
    for path, page in pages.items():
        for link in page.urls:
            url = urlsplit(urljoin(page.canonical, link))
            if url.netloc != urlsplit(home).netloc:
                continue
            target = PUBLIC / url.path.removeprefix(urlsplit(home).path)
            if target.is_dir():
                target /= "index.html"
            assert target.is_file(), (path, link)
            if url.fragment:
                assert url.fragment in pages[target].ids, (path, link)
    print(f"Checked {len(pages)} HTML files.")


def example(guide, label):
    source = (DOCS / (guide + ".md")).read_text()
    match = re.search(
        r'^```\w+ label:"' + re.escape(label) + r'"\n(.*?)^```$',
        source,
        re.MULTILINE | re.DOTALL,
    )
    assert match, (guide, label)
    return match[1]


def build(root):
    subprocess.run(
        [
            "poet",
            "make",
            "static-pages",
            ".",
            "--output-directory",
            "public",
            "--public-path",
            "https://example.com/",
        ],
        cwd=root,
        check=True,
    )
    return (root / "public/index.html").read_text()


def check_examples(root):
    for path in Path("content").rglob("*.md"):
        for header in re.findall(
            r"^\+\+\+\n(.*?)^\+\+\+$", path.read_text(), re.MULTILINE | re.DOTALL
        ):
            assert {"title", "layout", "description"} <= tomllib.loads(header).keys(), (
                path
            )

    def include(guide, name):
        path = root / name
        path.parent.mkdir(exist_ok=True)
        path.write_text(example(guide, name))
        return path

    first = "starting-out/create-your-first-page"
    index = include(first, "content/index.md")
    layout = include(first, "shortcodes/LayoutMinimal.rhai")
    html = build(root)
    assert "<h1>Field notes</h1>" in html and "<strong>perfectly still</strong>" in html

    second = "starting-out/add-more-pages"
    about = include(second, "content/about.md")
    include(second, "shortcodes/PageAbout.rhai")
    about.write_text(about.read_text().replace("LayoutMinimal", "PageAbout"))
    journal = "starting-out/organize-your-pages-as-collections"
    include(journal, "content/notebook.md")
    for path in (index, about):
        table = example(journal, f"content/{path.name} · collection")
        header, body = path.read_text().rsplit("+++", 1)
        path.write_text(header + "\n" + table + "+++" + body)

    for guide, name in [
        ("collections-navigation", "Menu"),
        ("previous-next-navigation", "Pager"),
        ("table-of-contents", "Contents"),
        ("repeatable-components", "Note"),
    ]:
        include("building-blocks/" + guide, f"shortcodes/{name}.rhai")
    include("../templating-engine/what-are-rhai-components", "shortcodes/Byline.rhai")
    for name in ("Banner", "Callout"):
        include(
            "../templating-engine/poet-and-jsx-differences", f"shortcodes/{name}.rhai"
        )
    layout.write_text(
        layout.read_text().replace(
            "{content}", "<Menu /><Contents />{content}<Pager />"
        )
    )
    with index.open("a") as page:
        page.write("\n## Morning\n\n<Note>\n  Rain.\n</Note>\n")
        page.write(
            '\n<Byline author="Ada" />\n\n<Callout type="banner">\n  Wind.\n</Callout>\n'
        )
    html = build(root)
    assert "By Ada" in html and '<aside class="banner">' in html and "Wind." in html
    for marker in (
        'href="#morning"',
        'rel="next"',
        "Notebook",
        "Rain.",
        '<aside class="note">',
    ):
        assert marker in html, marker
    about_html = (root / "public/about/index.html").read_text()
    assert 'rel="prev"' in about_html and "Written by the lake." in about_html

    # Exercise the separate custom esbuild example using the same project.
    css = root / "resources/css/layout-minimal.css"
    css.parent.mkdir(parents=True)
    for guide in (
        "starting-out/style-your-content",
        "building-blocks/repeatable-components",
    ):
        with css.open("a") as stylesheet:
            stylesheet.write(example(guide, "resources/css/layout-minimal.css"))
    for name in ("setup", "server"):
        include("../ai-assistants/connect", f"content/{name}.md")
    media = root / "resources/media"
    media.mkdir()
    copyfile("resources/media/press/zug.webp", media / "lake.webp")
    subprocess.run(
        [
            Path("node_modules/.bin/esbuild").resolve(),
            "resources/css/layout-minimal.css",
            "resources/media/lake.webp",
            "--bundle",
            "--loader:.webp=file",
            "--outdir=assets",
            "--metafile=esbuild-meta.json",
        ],
        cwd=root,
        check=True,
    )
    include("references/managing-assets", "shortcodes/LayoutMinimal.rhai")
    with index.open("a") as page:
        page.write("\n![A canoe](resources/media/lake.webp)\n")
    html = build(root)
    assert "layout-minimal.css" in html and ".webp" in html
    (stylesheet,) = (root / "public").rglob("layout-minimal.css")
    bundle = stylesheet.read_text()
    assert "64ch" in bundle and ".note" in bundle
    for name, port in (("setup", "8080"), ("server", "8000")):
        assert port in (root / f"public/{name}/index.html").read_text()


if __name__ == "__main__":
    check_pages()
    with TemporaryDirectory() as directory:
        check_examples(Path(directory))
    print("Validated front matter and built the tutorial.")
