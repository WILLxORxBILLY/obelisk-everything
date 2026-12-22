"""Regression checks for the retained package's file-integrity contract."""

from __future__ import annotations

import hashlib
import json
import runpy
from collections.abc import Callable
from pathlib import Path
from typing import cast

import pytest

# obelisk_record_view imports oversight.tools.relocation, which lives in the external
# Canonicle oversight repository, not in this one. Skip rather than abort collection.
pytest.importorskip(
    "oversight.tools.relocation",
    reason="needs the external Canonicle oversight repository (oversight.tools.relocation), not present in this checkout",
)

from obelisk_record_view import PROGRAM_PARTS, record_view, strip_program_pointer

# Repository root (this folder has no conftest; oversight restructure).
REPO_ROOT = Path(__file__).resolve().parents[5]

PACKAGE = REPO_ROOT / "oversight/records/obelisk"


def _manifest_validator() -> tuple[Callable[[Path], None], tuple[str, ...]]:
    namespace = runpy.run_path(str(PACKAGE / "verify.py"), run_name="package_integrity_test")
    return (
        cast(Callable[[Path], None], namespace["validate_manifest"]),
        cast(tuple[str, ...], namespace["REQUIRED"]),
    )


def test_retained_obelisk_manifest_matches_current_payload(tmp_path: Path) -> None:
    validate, _ = _manifest_validator()
    validate(record_view(PACKAGE, tmp_path / "record"))


def test_order_12_adds_only_the_program_folders_and_the_readme_pointer() -> None:
    manifest = json.loads((PACKAGE / "MANIFEST.json").read_text())
    readme = (PACKAGE / "README.md").read_bytes()
    stripped = strip_program_pointer(readme)
    assert hashlib.sha256(stripped).hexdigest() == manifest["files"]["README.md"]
    assert readme != stripped
    assert {p.name for p in PACKAGE.iterdir() if p.is_dir()} >= PROGRAM_PARTS


@pytest.mark.parametrize(
    "readme",
    [b"# Obelisk\n\nchanged\n", b"# Obelisk\n\n> **Obelisk program:** x\nnot quoted\n\nrest\n"],
)
def test_program_pointer_strip_rejects_other_readme_changes(readme: bytes) -> None:
    with pytest.raises(ValueError):
        strip_program_pointer(readme)


@pytest.mark.parametrize("mutation", ["changed", "missing", "unlisted", "symlink"])
def test_retained_manifest_rejects_invalid_payload(tmp_path: Path, mutation: str) -> None:
    validate, required = _manifest_validator()
    files = {}
    for name in required:
        if name == "MANIFEST.json":
            continue
        path = tmp_path / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(b"isolated integrity fixture\n")
        files[name] = hashlib.sha256(path.read_bytes()).hexdigest()
    (tmp_path / "MANIFEST.json").write_text(json.dumps({"files": files}))
    validate(tmp_path)
    target = tmp_path / "README.md"
    if mutation == "changed":
        target.write_bytes(b"changed fixture\n")
    elif mutation == "missing":
        target.unlink()
    elif mutation == "unlisted":
        (tmp_path / "unlisted.txt").write_text("unlisted fixture")
    else:
        target.unlink()
        target.symlink_to(tmp_path / "MODEL.md")
    with pytest.raises(ValueError):
        validate(tmp_path)


@pytest.mark.parametrize("mutation", ["shadow", "changed", "missing"])
def test_post_seal_additions_cannot_hide_record_changes(
    tmp_path: Path, monkeypatch: pytest.MonkeyPatch, mutation: str
) -> None:
    import obelisk_record_view as view

    package = tmp_path / "package"
    package.mkdir()
    (package / "sealed.md").write_text("sealed\n")
    (package / "added.md").write_text("added\n")
    (package / "MANIFEST.json").write_text(
        json.dumps({"files": {"sealed.md": hashlib.sha256(b"sealed\n").hexdigest()}})
    )
    listed = {"added.md": hashlib.sha256(b"added\n").hexdigest()}
    if mutation == "shadow":
        listed["sealed.md"] = hashlib.sha256(b"sealed\n").hexdigest()
    elif mutation == "changed":
        (package / "added.md").write_text("changed\n")
    else:
        (package / "added.md").unlink()
    additions = tmp_path / "additions.json"
    additions.write_text(json.dumps({"files": listed}))
    monkeypatch.setattr(view, "POST_SEAL_ADDITIONS", additions)
    with pytest.raises(ValueError):
        view.post_seal_additions(package)
