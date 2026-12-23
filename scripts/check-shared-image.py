import json
from pathlib import Path
import subprocess

image = json.loads(Path("/opt/lean-image.json").read_text())
project = Path(image["project"])
workspace = json.loads(Path("lake-manifest.json").read_text())
shared = json.loads((project / "lake-manifest.json").read_text())
expected = {p["name"]: p["rev"] for p in shared["packages"] if p["type"] == "git"}
expected["mathlib"] = image["revision"]
actual = {p["name"]: p["rev"] for p in workspace["packages"] if p["type"] == "git"}
assert Path("lean-toolchain").read_text().strip() == image["toolchain"], (Path("lean-toolchain").read_text().strip(), image["toolchain"])
assert {name: actual[name] for name in expected} == expected, (actual, expected)
packages = Path(workspace["packagesDir"])
if not packages.exists() and not packages.is_symlink():
    image_packages = Path("/repos/lean-categories/.lake/packages").resolve(strict=True)
    packages.parent.mkdir(parents=True, exist_ok=True)
    packages.symlink_to(image_packages, target_is_directory=True)
for name, revision in expected.items():
    target = project if name == "mathlib" else project / ".lake/packages" / name
    selected = packages / name
    assert selected.resolve(strict=True) == target.resolve(strict=True), (selected, target)
    head = subprocess.check_output(["git", "-C", str(target), "rev-parse", "HEAD"], text=True).strip()
    assert head == revision, (target, head, revision)
assert (project / ".lake/build/lib/lean/Mathlib.olean").is_file(), project
print(f"Using the image's shared Mathlib {image['revision']} on {image['toolchain']}; no cache fetch")
