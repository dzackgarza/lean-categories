"""The formal checkout must resolve the shared packages carried by the selected image."""

import json
import os
from pathlib import Path
import subprocess
import unittest

ROOT = Path(__file__).resolve().parents[1]


def fetch(url: str, **headers: str) -> bytes:
    """What the server holds at the address. Curl asks again after an answer such as 503, which says nothing about the pins."""
    options = [option for name, value in headers.items() for option in ("--header", f"{name}: {value}")]
    command = ["curl", "--fail", "--silent", "--show-error", "--location", "--retry", "5", "--max-time", "60", *options, url]
    return subprocess.run(command, check=True, stdout=subprocess.PIPE).stdout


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
