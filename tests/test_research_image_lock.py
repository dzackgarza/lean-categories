"""The formal checkout must resolve the shared packages carried by the selected image."""

import json
import os
from pathlib import Path
import unittest
from urllib.request import Request, urlopen

ROOT = Path(__file__).resolve().parents[1]


def fetch(url: str, **headers: str) -> bytes:
    with urlopen(Request(url, headers=headers), timeout=15) as response:
        return response.read()


class ResearchImageLockTest(unittest.TestCase):
    def test_shared_mathlib_closure(self) -> None:
        image = os.environ["RESEARCH_IMAGE"]
        prefix = "ghcr.io/dzackgarza/sage@sha256:"
        self.assertTrue(image.startswith(prefix), image)
        digest = "sha256:" + image.removeprefix(prefix)
        registry = "https://ghcr.io/v2/dzackgarza/sage"
        token = json.loads(fetch("https://ghcr.io/token?scope=repository:dzackgarza/sage:pull"))["token"]
        auth = {"Authorization": f"Bearer {token}"}
        manifest = json.loads(fetch(f"{registry}/manifests/{digest}", **auth, Accept="application/vnd.oci.image.manifest.v1+json"))
        config = json.loads(fetch(f"{registry}/blobs/{manifest['config']['digest']}", **auth))
        revision = config["config"]["Labels"]["dev.dzackgarza.mathlib.revision"]
        upstream = f"https://raw.githubusercontent.com/leanprover-community/mathlib4/{revision}"
        toolchain = fetch(f"{upstream}/lean-toolchain").decode().strip()
        shared = json.loads(fetch(f"{upstream}/lake-manifest.json"))["packages"]
        expected = {p["name"]: p["rev"] for p in shared if p["type"] == "git"}
        expected["mathlib"] = revision
        actual = {p["name"]: p["rev"] for p in json.loads((ROOT / "lake-manifest.json").read_text())["packages"]}
        self.assertEqual((ROOT / "lean-toolchain").read_text().strip(), toolchain)
        self.assertEqual({name: actual[name] for name in expected}, expected)
