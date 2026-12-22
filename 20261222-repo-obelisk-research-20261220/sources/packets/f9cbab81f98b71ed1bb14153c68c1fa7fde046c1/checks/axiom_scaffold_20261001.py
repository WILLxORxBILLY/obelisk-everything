"""October 1 scaffold rule. A pass is not a corpus result or a mapper."""

from __future__ import annotations

import hashlib
import json
import sqlite3
from collections.abc import Callable
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PACK = ROOT / "sources" / "axiom-fixed-height-20261001"
Essay = tuple[str, bool]


def require(condition: bool, message: str) -> None:
    if not condition:
        raise SystemExit(message)


def observed_scaffold(essays: tuple[Essay, ...]) -> tuple[Essay, ...]:
    """Every essay stays. Contradiction does not delete it and does not change A."""
    return essays


def compatible_package(essays: tuple[Essay, ...]) -> tuple[Essay, ...]:
    """QL3 package: jointly compatible commitments only. Not the scaffold."""
    return tuple(essay for essay in essays if essay[1])


def old_exclusion_policy(essays: tuple[Essay, ...]) -> tuple[Essay, ...]:
    return tuple(essay for essay in essays if essay[1])


def keeps_contradiction(
    policy: Callable[[tuple[Essay, ...]], tuple[Essay, ...]],
) -> bool:
    essays = (("conform", True), ("opposed", False))
    kept = policy(essays)
    return ("opposed", False) in kept and ("conform", True) in kept


def adopted_radius(incompatible: bool) -> float | None:
    del incompatible
    return None


def invented_radius(incompatible: bool) -> float | None:
    return 1.0 if incompatible else 0.0


def section(text: str, start: str) -> str:
    return text.split(start, 1)[1].split("\n## ", 1)[0]


def prose(label: str, text: str, required: tuple[str, ...], forbidden: tuple[str, ...]) -> None:
    for phrase in required:
        require(phrase in text, label + " omitted " + phrase)
    for phrase in forbidden:
        require(phrase not in text, label + " restored " + phrase)
        try:
            prose(label, text + "\n" + phrase, (), (phrase,))
        except SystemExit:
            continue
        raise SystemExit("stale current claim escaped: " + phrase)


def main() -> None:
    cutoffs = json.loads((PACK / "CUTOFFS.json").read_text())
    require(not cutoffs["rows_after_cutoff"], "cutoff was widened")
    for lane in cutoffs["lanes"]:
        visible_path = ROOT / lane["visible_source"]
        seal_path = ROOT / lane["published_seal"]
        visible = visible_path.read_bytes()
        seal = seal_path.read_bytes()
        require(
            hashlib.sha256(visible).hexdigest() == lane["visible_source_sha256"],
            lane["name"] + " snapshot hash changed",
        )
        require(
            hashlib.sha256(seal).hexdigest() == lane["seal_sha256"],
            lane["name"] + " seal hash changed",
        )
        records = json.loads(visible)
        require(len(records) == lane["visible_rows"], lane["name"] + " record count changed")
        roles: dict[str, int] = {}
        for row in records:
            roles[row["role"]] = roles.get(row["role"], 0) + 1
        require(roles == lane["roles"], lane["name"] + " roles changed")
        require(records[-1]["id"] == lane["cutoff_row"], lane["name"] + " cutoff changed")
        oversight = Path(lane["seal_oversight_path"])
        if oversight.is_file():
            require(oversight.read_bytes() == seal, lane["name"] + " seal drifted from oversight")
        database = Path(cutoffs["database"])
        if database.is_file():
            uri = f"file:{database}?mode=ro"
            with sqlite3.connect(uri, uri=True) as connection:
                rows = connection.execute(
                    "SELECT id, role, content FROM messages WHERE session_id=? ORDER BY id",
                    (lane["session_id"],),
                ).fetchall()
            require(
                not any(row[0] > lane["cutoff_row"] for row in rows),
                lane["name"] + " session continued past cutoff",
            )
            packaged = [(row["id"], row["role"], row["content"]) for row in records]
            live = {
                (row[0], row[1], row[2])
                for row in rows
                if row[1] in {"user", "assistant"} and (row[2] or "").strip()
            }
            require(
                set(packaged) == live, lane["name"] + " tail differs from the packaged snapshot"
            )
        disposition = (PACK / "DISPOSITION.md").read_text()
        for row in records:
            require(f"| {row['id']} |" in disposition, "missing disposition " + str(row["id"]))
    pilot = PACK / "PILOT-CORRECTION.md"
    require(
        hashlib.sha256(pilot.read_bytes()).hexdigest() == cutoffs["pilot_correction"]["sha256"],
        "pilot correction changed",
    )
    require("1555087188293722129" in (PACK / "ERRATA.md").read_text(), "pilot citation missing")
    classified = json.loads((PACK / "corpus-visible-source.json").read_text())
    mixed = next(row for row in classified if row["id"] == 8385)
    require("generated_collective_script" in mixed["source_class"], "row 8385 was reclassified")

    essays = (("conform", True), ("opposed", False))
    require(keeps_contradiction(observed_scaffold), "scaffold dropped a contradictory essay")
    require(
        not keeps_contradiction(old_exclusion_policy), "old exclusion policy counted as current"
    )
    require(
        compatible_package(essays) == (("conform", True),),
        "incompatible essay entered the compatible package",
    )
    require(adopted_radius(True) is None, "contradiction supplied a radius")
    require(invented_radius(True) is not None, "negative control lost its radius")
    require(adopted_radius(True) != invented_radius(True), "invented radius was adopted")

    model = (ROOT / "MODEL.md").read_text()
    allowance = (ROOT / "proofs" / "axiom-allowance.md").read_text()
    prose(
        "M23",
        section(model, "## M23"),
        (
            "does not exclude that work from the observed scaffold",
            "does not revise or falsify the fixed A",
            "not an adopted default",
        ),
        (
            "can exclude an essay from this local observing set",
            "remains recorded outside that local package",
            "best available estimator",
        ),
    )
    prose(
        "M24",
        section(model, "## M24"),
        ("not unsettled geometry",),
        (
            "How those coordinates are read, so that a corpus point stays outside the circle, is open.",
        ),
    )
    prose(
        "QL1",
        section(allowance, "## QL1."),
        ("does not remove the essay from the observed scaffold",),
        ("justify exclusion from this local observing set",),
    )
    spec = json.loads((ROOT / "checks" / "spec.json").read_text())["axiom_scaffold_20261001"]
    require(spec["scaffold"].startswith("contradictory_essay_stays"), "spec lost the scaffold rule")
    require("nine fully open archives" not in model, "unsupported open-archive count returned")
    print(json.dumps({"status": "PASS_AXIOM_SCAFFOLD_20261001", "whole_model_proved": False}))


if __name__ == "__main__":
    main()
