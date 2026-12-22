"""Read-only installed Doriot serialization size; never calls API or engine.

Required snapshot format for exact framed measurement: all arguments to installed
format_untrusted_target except diff, head, base and paths; PLUS `complete` true.
Do not label partial reconstructed discussion a current exact snapshot.
"""

import argparse
import hashlib
import importlib
import json
import re
import subprocess
import sys
from pathlib import Path
from typing import Any

ap = argparse.ArgumentParser()
ap.add_argument("--repo", default="/Users/founder/Developer/canonicle-build-product")
ap.add_argument("--base", default="df502d93dcf3f7dc0f546c6e73873c23730b5872")
ap.add_argument("--head", default="34c678aa3d246de1598c25b40d4759aa78e654ed")
ap.add_argument("--snapshot", type=Path)
ap.add_argument("--output", type=Path, required=True)
a = ap.parse_args()
installed = Path("/Users/founder/Developer/canonicle-desk")
sys.path.insert(0, str(installed))
d = importlib.import_module("mini.doriot")
assert d.__file__ is not None


def git(*args: str, cwd: str | Path = a.repo) -> bytes:
    return subprocess.check_output(["git", "--no-optional-locks", *args], cwd=cwd)


def sha(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


# The installed actual loader uses --binary; do not substitute ordinary git diff.
raw = git("diff", "--binary", f"{a.base}...{a.head}")
plain = git("diff", f"{a.base}...{a.head}")
contract = git(
    "show",
    "HEAD:.claude/skills/doriot/SKILL.md",
    cwd="/Users/founder/Developer/canonicle-oversight",
).decode()
sections: list[dict[str, Any]] = []
for chunk in re.split(rb"(?m)^diff --git ", raw)[1:]:
    block = b"diff --git " + chunk
    sections.append({"header": chunk.split(b"\n", 1)[0].decode(), "bytes": len(block)})
# A missing snapshot is not silently replaced by fabricated empty discussion.
if a.snapshot:
    snapshot = json.loads(a.snapshot.read_text())
    assert snapshot.pop("complete", False) is True, "requires complete retained discussion snapshot"
    required = {
        "kind",
        "number",
        "title",
        "body",
        "comments",
        "reviews",
        "review_comments",
        "review_threads",
        "ci_rollup",
        "residue",
    }
    assert set(snapshot) == required, (set(snapshot), required)
    status = "EXACT_FOR_RETAINED_SNAPSHOT_NOT_LIVE_BOARD"
else:
    snapshot = dict(
        kind="pr",
        number=426,
        title="",
        body="",
        comments=[],
        reviews=[],
        review_comments=[],
        review_threads=[],
        ci_rollup="(none)",
        residue="(none)",
    )
    status = "LOWER_BOUND_MISSING_EXACT_CURRENT_DISCUSSION"
packet = d.user_packet(
    d.format_untrusted_target(
        **snapshot,
        base=a.base,
        head=a.head,
        paths=d.paths_from_diff(raw.decode()),
        diff=raw.decode(),
    )
)
prompt = d.codex_user_prompt(contract, packet)
report = {
    "status": status,
    "installed_module": str(Path(d.__file__)),
    "installed_module_sha256": sha(Path(d.__file__).read_bytes()),
    "installed_commit": git("rev-parse", "HEAD", cwd=installed).decode().strip(),
    "contract_commit": git("rev-parse", "HEAD", cwd="/Users/founder/Developer/canonicle-oversight")
    .decode()
    .strip(),
    "contract_sha256": sha(contract.encode()),
    "contract_bytes": len(contract.encode()),
    "base": a.base,
    "head": a.head,
    "plain_diff_bytes": len(plain),
    "actual_binary_diff_bytes": len(raw),
    "actual_diff_sha256": sha(raw),
    "packet_bytes": len(packet.encode()),
    "codex_full_prompt_bytes": len(prompt.encode()),
    "unchanged_limit": d.PACKET_LIMIT,
    "headroom": d.PACKET_LIMIT - len(prompt.encode()),
    "sections": sorted(sections, key=lambda x: x["bytes"], reverse=True),
    "missing_exact_inputs": []
    if a.snapshot
    else [
        "current full REST comments incl exact created_at metadata for steer5754015194",
        "current PR title and body together with current head/base snapshot",
        "complete review/review-comment/review-thread collections",
        "current required-CI rollup",
    ],
}
a.output.write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps({k: v for k, v in report.items() if k not in ("sections",)}, indent=2))
