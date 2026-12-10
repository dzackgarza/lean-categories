"""Follow links in the rendered Quarto site and open a correspondence in Chrome."""

import filecmp
from functools import partial
from html.parser import HTMLParser
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
import json
from pathlib import Path
import shutil
import subprocess
from tempfile import TemporaryDirectory
from threading import Thread
from urllib.parse import urljoin, urlsplit
from urllib.request import urlopen


SITE = Path(__file__).resolve().parents[2] / "site"


class Links(HTMLParser):
    def __init__(self, markup):
        super().__init__()
        self.anchors = []
        self.feed(markup)

    def handle_starttag(self, tag, attrs):
        if tag == "a":
            self.anchors.append(dict(attrs))

    def ending(self, suffix):
        return next(a for a in self.anchors if a.get("href", "").endswith(suffix))


def links(url):
    with urlopen(url) as response:
        return Links(response.read().decode())


def inspect(home):
    homepage = links(home)
    download = urljoin(home, homepage.ending("foundational.jsonl")["href"])
    exported = SITE / "literature-links/foundational.jsonl"
    deployed = SITE / urlsplit(download).path.lstrip("/")
    assert filecmp.cmp(deployed, exported, shallow=False)
    directory = urljoin(home, homepage.ending("literature-links/index.html")["href"])
    books = links(directory)
    catalogue = urljoin(home, "catalogues/index.html")
    assert urljoin(catalogue, links(catalogue).ending("foundational.jsonl")["href"]) == download

    chapter = urljoin(home, "sources/fc06/c01.html")
    hartshorne = urljoin(chapter, links(chapter).ending("fc06.html#FC06-C01-U007")["href"])
    with deployed.open("rb") as stream:
        for unit in ("FC06-C01-U007", "FC02-C08-U001", "FC17-KER-U00003"):
            source = unit[:4].lower()
            page = urljoin(directory, books.ending(source + ".html")["href"])
            anchor = links(page).ending("#" + unit)
            assert anchor["id"] == unit
            if source == "fc06":
                assert urljoin(page, anchor["href"]) == hartshorne
            for span in anchor["data-spans"].split(","):
                first, last = map(int, span.split("-"))
                stream.seek(first)
                record = json.loads(stream.read(last - first + 1))
                assert record["id"] == unit and record["subject"]

    with TemporaryDirectory() as profile:
        chrome = shutil.which("google-chrome") or shutil.which("chromium")
        result = subprocess.run(
            [chrome, "--headless", "--no-sandbox", "--disable-dev-shm-usage",
             "--virtual-time-budget=15000", "--user-data-dir=" + profile,
             "--dump-dom", hartshorne],
            capture_output=True, text=True, check=True, timeout=60,
        )
    evidence = Links(result.stdout)
    assert any("/blob/" in a.get("href", "") and "Mathlib/" in a["href"] for a in evidence.anchors)
    assert any("/git/blobs/" in a.get("href", "") for a in evidence.anchors)


if __name__ == "__main__":
    handler = partial(SimpleHTTPRequestHandler, directory=SITE)
    with ThreadingHTTPServer(("127.0.0.1", 0), handler) as server:
        thread = Thread(target=server.serve_forever, daemon=True)
        thread.start()
        try:
            inspect(f"http://127.0.0.1:{server.server_port}/_site/index.html")
        finally:
            server.shutdown()
