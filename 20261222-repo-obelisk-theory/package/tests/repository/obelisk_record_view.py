"""Read-only view of the retained canonicle-build Obelisk record.

Order 12 (Will #hermes 1559995397189927004, 1559998427239284910) put the Obelisk
program at ``oversight/research/obelisk/program/`` and its import receipts at
``program-import/``, beside the retained record. Will allowed one byte change to the
record: a pointer paragraph at the top of ``README.md``. This view leaves out the
program folders and removes that one paragraph, so the record's own manifest
check runs on exactly the bytes it binds. Later, Will's structure order
(#hermes 1560188249614319697) added ``history/`` and the hash-bound post-seal
additions listed in ``fixtures/obelisk_post_seal_additions.json``; the view leaves
those out too.

The oversight restructure (Will #hermes 1560230370564120599) made the record root
``oversight/records/obelisk/`` and moved some sealed members out of it: the approval
carriers to ``oversight/obelisk/theory/`` and product-map rows to the Canonicle
folders. Their bytes did not change. ``oversight/records/RELOCATION-20261015.json``
records each move; the view links every sealed member from its current path, so the
manifest still checks the full sealed membership. The program's documentation audit
moved into the record root as ``source-audit/``; it is not a record member.
"""

from __future__ import annotations

import hashlib
import json
import os
import shutil
from pathlib import Path

from oversight.tools.relocation import RECORD, current_path

# history/ holds overruled material and pointer entries (Will #hermes 1560188249614319697).
# source-audit/ is the program's documentation audit (Will #hermes 1560230370564120599).
PROGRAM_PARTS = frozenset({"program-import", "history", "source-audit"})
POST_SEAL_ADDITIONS = Path(__file__).resolve().parent / "fixtures/obelisk_post_seal_additions.json"
# PR218 administrative import receipts are not part of the older scientific seal.
VIEWER_POST_SEAL_ADDITIONS = Path(__file__).resolve().parent / "fixtures/obelisk_viewer_post_seal_20261018.json"
# The record root as MANIFEST.json and the post-seal list name it.
RECORDED_ROOT = "oversight/research/obelisk/"


def member_path(package: Path, name: str) -> Path:
    """Return the current file for a member named relative to the sealed record root."""
    local = package / name
    if local.exists() or local.is_symlink():
        return local
    repository = package.resolve().parents[2]
    if not (repository / RECORD).is_file():
        return local
    return repository / current_path(RECORDED_ROOT + name, repository)


def post_seal_additions(package: Path) -> frozenset[str]:
    """Return the files added after the seal, after checking each one's SHA-256.

    The additions land MISSING material where the placement map says (Will #hermes
    1560188249614319697). They never replace a sealed member: a listed path that
    MANIFEST.json binds, a missing file or a changed hash raises ValueError.
    """
    predecessor_bytes = POST_SEAL_ADDITIONS.read_bytes()
    listed = json.loads(predecessor_bytes)["files"]
    successor = json.loads(VIEWER_POST_SEAL_ADDITIONS.read_text(encoding="utf-8"))
    if hashlib.sha256(predecessor_bytes).hexdigest() != successor["predecessor_sha256"]:
        raise ValueError("post-seal viewer predecessor changed")
    additions = successor["files"]
    if set(additions) & set(listed):
        raise ValueError("post-seal viewer successor overlaps predecessor")
    for name in additions:
        if Path(name).is_absolute() or ".." in Path(name).parts or not name.startswith("viewer/2026-10-18-import/"):
            raise ValueError("unsafe post-seal viewer receipt member")
    listed.update(additions)
    sealed = json.loads((package / "MANIFEST.json").read_text(encoding="utf-8"))["files"]
    for name, sha in listed.items():
        if name in sealed:
            raise ValueError(f"post-seal addition shadows a sealed member: {name}")
        path = member_path(package, name)
        if not path.is_file() or path.is_symlink():
            raise ValueError(f"post-seal addition missing: {name}")
        if hashlib.sha256(path.read_bytes()).hexdigest() != sha:
            raise ValueError(f"post-seal addition changed: {name}")
    return frozenset(listed)


README_HEAD = b"# Obelisk\n\n"
POINTER_START = b"> **Obelisk program:**"


def strip_program_pointer(data: bytes) -> bytes:
    """Return the README bytes without the order 12 pointer paragraph."""
    if not data.startswith(README_HEAD + POINTER_START):
        raise ValueError("README.md does not start with the program pointer paragraph")
    rest = data[len(README_HEAD) :]
    end = rest.index(b"\n\n")
    if not all(line.startswith(b">") for line in rest[:end].split(b"\n")):
        raise ValueError("program pointer paragraph is not one block quote")
    return README_HEAD + rest[end + 2 :]


def _place(source: Path, target: Path, relative: Path) -> None:
    target.parent.mkdir(parents=True, exist_ok=True)
    if relative == Path("README.md"):
        target.write_bytes(strip_program_pointer(source.read_bytes()))
    elif source.is_symlink():
        target.symlink_to(os.readlink(source))
    else:
        try:
            os.link(source, target)
        except OSError:
            shutil.copy2(source, target)


def record_view(package: Path, destination: Path) -> Path:
    """Build the record as it was before order 12, without copying file data twice."""
    added = post_seal_additions(package)
    for path in sorted(package.rglob("*")):
        relative = path.relative_to(package)
        if relative.parts[0] in PROGRAM_PARTS or relative.as_posix() in added:
            continue
        if "__pycache__" in relative.parts or ".ruff_cache" in relative.parts:
            continue
        if path.is_dir() and not path.is_symlink():
            continue
        _place(path, destination / relative, relative)
    # Sealed members that the restructure moved out of the record root.
    sealed = json.loads((package / "MANIFEST.json").read_text(encoding="utf-8"))["files"]
    for name in sorted(sealed):
        target = destination / name
        if target.exists() or target.is_symlink():
            continue
        source = member_path(package, name)
        if source.exists() or source.is_symlink():
            _place(source, target, Path(name))
    return destination
