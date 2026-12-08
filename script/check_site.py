#!/usr/bin/env python3
"""Check local asset, page, anchor, and search URLs in a Jekyll build."""
import argparse
import json
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urljoin, urlsplit


class Document(HTMLParser):
    def __init__(self, text):
        super().__init__(convert_charrefs=True)
        self.ids = set()
        self.duplicates = set()
        self.urls = []
        self.feed(text)

    def handle_starttag(self, tag, attrs):
        attributes = dict(attrs)
        if element_id := attributes.get("id"):
            if element_id in self.ids:
                self.duplicates.add(element_id)
            self.ids.add(element_id)
        for name in ("href", "src", "action", "data-index"):
            if value := attributes.get(name):
                self.urls.append(value)


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("directory", type=Path)
parser.add_argument("baseurl", nargs="?", default="")
args = parser.parse_args()
root = args.directory.resolve()
base = args.baseurl.rstrip("/")
documents = {
    file.resolve(): Document(file.read_text(encoding="utf-8"))
    for file in root.rglob("*.html")
}
errors = []
checks = 0


def check_url(source, page_url, url):
    global checks
    parts = urlsplit(urljoin(page_url, url))
    if parts.scheme or parts.netloc:
        return
    checks += 1
    page_path = unquote(parts.path)
    if base and not page_path.startswith(base + "/"):
        errors.append(f"{source}: base path missing in {url!r}")
        return
    target = root / page_path.removeprefix(base).lstrip("/")
    if target.is_dir():
        target /= "index.html"
    target = target.resolve()
    if not target.is_relative_to(root) or not target.is_file():
        errors.append(f"{source}: missing target {url!r}")
    elif parts.fragment and target in documents and unquote(parts.fragment) not in documents[target].ids:
        errors.append(f"{source}: missing anchor {url!r}")


for file, document in sorted(documents.items()):
    name = file.relative_to(root).as_posix()
    page_url = f"{base}/{name.removesuffix('index.html')}"
    for duplicate in sorted(document.duplicates):
        errors.append(f"{name}: duplicate id {duplicate!r}")
    for url in document.urls:
        check_url(name, page_url, url)

search_entries = 0
if not (root / "search-index.json").is_file():
    errors.append("Missing the English search index.")
for index_path in root.rglob("search-index.json"):
    index = json.loads(index_path.read_text(encoding="utf-8"))
    search_entries += len(index)
    index_name = index_path.relative_to(root).as_posix()
    for entry in index:
        check_url(index_name, f"{base}/{index_name}", entry["url"])

if errors or not documents:
    raise SystemExit("\n".join(errors) or "No generated pages found.")
print(f"Checked {len(documents)} HTML pages, {search_entries} search entries, and {checks} local references.")
