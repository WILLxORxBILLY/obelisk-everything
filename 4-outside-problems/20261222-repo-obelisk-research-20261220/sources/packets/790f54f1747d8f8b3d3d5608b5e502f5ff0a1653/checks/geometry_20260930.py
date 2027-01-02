"""September 30 envelope conditions. A pass is not a corpus result or a mapper."""

from __future__ import annotations

import hashlib
import json
import sqlite3
from fractions import Fraction as F
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PACK = ROOT / "sources" / "geometry-20260930"


def require(condition: bool, message: str) -> None:
    if not condition:
        raise SystemExit(message)


def volume_factor(slope: F, height: F) -> F:
    return slope**2 * height**3


def main() -> None:
    cutoffs = json.loads((PACK / "CUTOFFS.json").read_text())
    snapshot = (PACK / "visible-source.json").read_bytes()
    seal = (PACK / "seal.md").read_bytes()
    require(
        hashlib.sha256(snapshot).hexdigest() == cutoffs["snapshot_sha256"],
        "geometry snapshot hash changed",
    )
    require(
        hashlib.sha256(seal).hexdigest() == cutoffs["seal_sha256"], "geometry seal hash changed"
    )
    records = json.loads(snapshot)
    require(len(records) == 102, "geometry record count changed")
    require(sum(row["role"] == "user" for row in records) == 50, "geometry user count changed")
    require(records[0]["id"] == 8108 and records[-1]["id"] == 8281, "geometry cutoff changed")
    require(
        records[-2]["platform_message_id"] == "1555036068766679182",
        "last founder message changed",
    )
    oversight = Path(cutoffs["seal_oversight_path"])
    if oversight.is_file():
        require(oversight.read_bytes() == seal, "packaged seal differs from oversight bytes")
    database = Path(cutoffs["database"])
    if database.is_file():
        uri = f"file:{database}?mode=ro"
        with sqlite3.connect(uri, uri=True) as connection:
            rows = connection.execute(
                "SELECT id, role, content FROM messages WHERE session_id=? ORDER BY id",
                (cutoffs["session_id"],),
            ).fetchall()
        visible = [
            (row[0], row[1], row[2])
            for row in rows
            if row[1] in {"user", "assistant"} and (row[2] or "").strip()
        ]
        packaged = [(row["id"], row["role"], row["content"]) for row in records]
        require(visible == packaged, "live geometry tail differs from the packaged snapshot")
        require(not any(row[0] > 8281 for row in rows), "geometry session continued past cutoff")

    # Declared profiles only. Sharing a tip does not identify the minimizers.
    require(volume_factor(F(2), F(1)) == 4, "anchored linear factor")
    require(4 * (F(1) + F(1, 2)) == 6, "free linear factor grows")
    require(4 * F(1) == 4, "linear minimum is the shared apex")
    anchored = volume_factor(F(2), F(1))
    free_half = volume_factor(F(2) / (1 + 2 * F(1, 2)), F(1) + F(1, 2))
    require(anchored == 4, "piecewise anchored factor")
    require(free_half == F(27, 8), "free factor at a=1/2")
    require(free_half < anchored, "minimizers were not separated")
    require(3 * (1 + 2 * F(1, 2)) == 4 * (1 + F(1, 2)), "critical-point identity")

    # V does not take population or residual as an argument.
    def product(activation: F, dynamics: F) -> F:
        return activation * dynamics

    few = 2
    many = 1000
    require(product(F(1), F(1)) == 1, "full activation is not small")
    require(product(F(1, 10), F(1, 10)) == F(1, 100), "small V needs small factors")
    require(few != many and product(F(1), F(1)) == 1, "population entered V")

    model = (ROOT / "MODEL.md").read_text()
    interfaces = (ROOT / "proofs" / "interfaces.md").read_text()
    conjecture = (ROOT / "CONJECTURE.md").read_text()
    for phrase in (
        "local primitive",
        "both acute angles are 45°",
        "does not supply an empirical instrument",
        "assigns falsifiability to the statement",
        "maximally context-light",
        "withdraws that semantic attachment",
        "not a new assent gate",
        "1555016920082944101",
        "1555021439256764468",
        "The bottom pin is withdrawn",
        "The flawed study does not crown one",
        "not this significance requirement",
        "is historical",
        "deterministic, replicable",
        "Few receptors do not imply small V",
    ):
        require(phrase in model, "MODEL omitted " + phrase)
    section = interfaces.split("## I3.", 1)[1].split("## I4.", 1)[0]
    for phrase in (
        "27/8",
        "not a domain rule",
        "not a current mandatory condition",
    ):
        require(phrase in section, "I3 omitted " + phrase)
    current = "\n".join((model, section, conjecture, (ROOT / "PROOF.md").read_text()))
    current += (PACK / "CORRECTIONS.md").read_text()
    require("ρ(d)=√d" not in current, "withdrawn profile returned to current text")
    require("1/n²" not in current, "withdrawn sample returned to current text")
    historical = PACK / "historical-operator" / "CORRECTIONS.md"
    require(
        hashlib.sha256(historical.read_bytes()).hexdigest()
        == "1b5b1870f89acbf39b6e3a6b38874032a27a85f2bbe121fd30ddea0c37978064",
        "historical operator note changed",
    )
    require("cannot land within the cone, only outside it" in model, "corpus-point rule missing")
    require(
        "not evidence that the stipulated surface is false" in model,
        "inside report still falsifies the surface",
    )
    require("not an instrument" in model, "efficiency ratio still installed")
    binding = ROOT / "reviews/geometry-484/accepted/review-binding.json"
    require(
        hashlib.sha256(binding.read_bytes()).hexdigest()
        == "ad87c893d86b46639949a09fa84a5b1e4355fdc0769a96682d93319e62f29c6e",
        "first-seal review binding changed",
    )
    require("local 45° primitive" in conjecture, "conjecture omitted the primitive")
    require("Per-axiom outline variation is historical" in conjecture, "Q9 left the outline open")
    require(
        "bounded-ratio condition" not in conjecture,
        "withdrawn existence condition returned",
    )
    print(json.dumps({"status": "PASS_GEOMETRY_20260930", "whole_model_proved": False}))


if __name__ == "__main__":
    main()
