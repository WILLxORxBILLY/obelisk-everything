"""October 1 primitive axes and corpus sampling. A pass is not a mapper or a proof."""

from __future__ import annotations

import hashlib
import json
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PACK = ROOT / "sources" / "primitive-axes-corpus-20261001"
WORLDS = ("2027", "2028", "2036", "2037", "never")
DEFEATED = ("not ", "defeats", "assumption", "correction", "historical", "hermes wrote")


def require(condition: bool, message: str) -> None:
    if not condition:
        raise SystemExit(message)


def falsifiers(holds: set[str]) -> frozenset[str]:
    return frozenset(world for world in WORLDS if world not in holds)


def by_year(limit: int) -> frozenset[str]:
    holds = {world for world in WORLDS if world != "never" and int(world) <= limit}
    return falsifiers(holds)


def in_year(year: str) -> frozenset[str]:
    return falsifiers({year})


def higher(left: frozenset[str], right: frozenset[str]) -> bool:
    """Smaller falsifier set sits higher. Equality is not an order."""
    return left < right


def adopted_cases(now: int) -> dict[str, str]:
    """The connected reading. `now` is the passing clock and does not enter."""
    del now
    by_2027 = by_year(2027)
    by_2036 = by_year(2036)
    point_2027 = in_year("2027")
    point_2036 = in_year("2036")
    require(higher(by_2036, by_2027), "wider hedge did not sit higher")
    require(len(point_2027) == len(point_2036), "point years changed count")
    require(not higher(point_2027, point_2036), "point years were ranked by inclusion")
    require(not higher(point_2036, point_2027), "point years were ranked by inclusion")
    return {
        "dow-by-2027": "proper-superset-of-by-2036",
        "dow-by-2036": "proper-subset-and-higher",
        "point-2027-2036": "equal-and-clock-inert",
        "quarters-years": "quarters-more-falsifiable-all-else-equal",
        "fed-memo": "material-not-forced",
        "opposed-essay": "stays-and-axiom-fixed",
        "added-sample": "radius-unchanged",
        "three-instances": "distinct-positions",
        "practical-check": "unresolved-no-scalar",
        "renderer-blinding": "proposed-not-ruling",
    }


def elapsed_moves_height(now: int) -> str:
    return "elapsed-time-moves-height" if now else "equal-and-clock-inert"


def conclusions_are_oughts(kind: str) -> str:
    require(kind == "conclusion", "control lost the conclusion label")
    return "constitutive"


def corpus_fits(height: float, samples: int) -> float:
    return (1 - height) + samples / 100


def surface_radius(height: float, samples: int) -> float:
    del samples
    return 1 - height


def instance_positions(content: str, wordings: tuple[str, ...]) -> tuple[tuple[str, str], ...]:
    return tuple((content, wording) for wording in wordings)


def combined_height(logical: str, practical: str) -> float | None:
    del logical, practical
    return None


def averaged_height(logical: float, practical: float) -> float:
    return (logical + practical) / 2


def reading_table(section: str) -> dict[str, str]:
    rows: dict[str, str] = {}
    for line in section.splitlines():
        if not line.startswith("|") or line.startswith("| Case") or line.startswith("|---"):
            continue
        cells = [cell.strip() for cell in line.strip("|").split("|")]
        require(len(cells) == 3, "reading table lost a column")
        rows[cells[0]] = cells[2]
    return rows


def section(text: str, start: str) -> str:
    return text.split(start, 1)[1].split("\n## ", 1)[0]


def stale_claim(sentence: str) -> str | None:
    lowered = " ".join(sentence.lower().split())
    probes = (
        ("conclusions are oughts", "forced-constitutive"),
        ("elapsed time moves height", "clock-moves-height"),
        ("the corpus fits the surface", "corpus-fits-surface"),
        ("as the current base axes", "stale-base-axes"),
        ("as the current semantic base", "stale-semantic-base"),
    )
    for phrase, name in probes:
        if phrase in lowered and not any(mark in lowered for mark in DEFEATED):
            return name
    return None


def reject_stale(label: str, text: str) -> None:
    for sentence in text.replace("\n", " ").split("."):
        found = stale_claim(sentence)
        require(found is None, label + " states " + str(found))


def main() -> None:
    cutoffs = json.loads((PACK / "CUTOFFS.json").read_text())
    require(not cutoffs["rows_after_cutoff"], "cutoff was widened")
    require(cutoffs["live_content_match_at_publication"], "tail was not rechecked")
    bindings = json.loads((PACK / "SOURCE-BINDINGS.json").read_text())
    require(
        hashlib.sha256((PACK / "SOURCE-BINDINGS.json").read_bytes()).hexdigest()
        == cutoffs["baseline"]["source_bindings_sha256"],
        "source bindings changed",
    )
    disposition = (PACK / "DISPOSITION.md").read_text()
    for lane in cutoffs["lanes"]:
        visible = (ROOT / lane["visible_source"]).read_bytes()
        seal = (ROOT / lane["published_seal"]).read_bytes()
        require(hashlib.sha256(visible).hexdigest() == lane["visible_source_sha256"], "snapshot")
        require(hashlib.sha256(seal).hexdigest() == lane["seal_sha256"], "seal")
        bound = next(item for item in bindings["sessions"] if item["label"] == lane["name"])
        require(hashlib.sha256(visible).hexdigest() == bound["visible_source_sha256"], "binding")
        require(hashlib.sha256(seal).hexdigest() == bound["seal_sha256"], "binding seal")
        payload = json.loads(visible)
        records = payload["records"]
        require(len(records) == lane["visible_rows"], "record count")
        require(records[-1]["id"] == lane["cutoff_row"], "cutoff row")
        roles: dict[str, int] = {}
        for row in records:
            roles[row["role"]] = roles.get(row["role"], 0) + 1
            digest = hashlib.sha256(row["content"].encode()).hexdigest()
            require(digest == row["content_sha256"], "content hash " + str(row["id"]))
            require("reasoning" not in row, "hidden reasoning published")
            require(f"| {row['id']} |" in disposition, "missing disposition " + str(row["id"]))
        require(roles == lane["roles"], "roles changed")
        require(sum(1 for row in records if row["compacted"]) == 0, "compacted row appeared")
        oversight = Path(lane["seal_oversight_path"])
        if oversight.is_file():
            require(oversight.read_bytes() == seal, "seal drifted from oversight")
        database = Path(cutoffs["database"])
        if database.is_file():
            uri = f"file:{database}?mode=ro"
            with sqlite3.connect(uri, uri=True) as connection:
                live_rows = connection.execute(
                    "SELECT id, role, content FROM messages WHERE session_id=? ORDER BY id",
                    (lane["session_id"],),
                ).fetchall()
            require(
                not any(row[0] > lane["cutoff_row"] for row in live_rows),
                lane["name"] + " continued",
            )
            packaged = {(row["id"], row["role"], row["content"]) for row in records}
            live = {
                (row[0], row[1], row[2])
                for row in live_rows
                if row[1] in {"user", "assistant"} and (row[2] or "").strip()
            }
            require(packaged == live, lane["name"] + " tail differs")
    require(
        "conclusions are oughts" in (PACK / "mapping-published-seal.md").read_text().lower(),
        "seal lost the historical error",
    )
    require(not (PACK / "issue-audit").exists(), "tool audit was published")

    model = (ROOT / "MODEL.md").read_text()
    current = section(model, "## M31")
    decision = (PACK / "decision-021.md").read_text()
    essay = (PACK / "decision-020.md").read_text()
    repo = ROOT.parents[2] / "docs" / "decisions"
    live_021 = repo / "021-obelisk-primitive-axes-and-corpus-sampling.md"
    live_020 = repo / "020-single-essay-and-local-axiom.md"
    if live_021.is_file():
        require(
            live_021.read_bytes() == (PACK / "decision-021.md").read_bytes(), "decision021 drifted"
        )
    if live_020.is_file():
        require(
            live_020.read_bytes() == (PACK / "decision-020.md").read_bytes(), "decision020 drifted"
        )
    historical, capture = essay.split("**Conclusion and expression capture, 2026-10-01.**", 1)
    require("local axiom" in historical, "historical decision020 wording was rewritten")
    require("may exclude the essay from that local observing set" in historical, "history dropped")
    require(
        "operative axiom" in capture and "content record" in capture, "capture lost the relation"
    )
    require("stays in the observed scaffold" in essay, "fixed-axiom section dropped")

    table = reading_table(current)
    for now in (0, 2027, 2036):
        require(table == adopted_cases(now), "reading table drifted from the falsifier reading")
        require(elapsed_moves_height(now) != table["point-2027-2036"] or now == 0, "clock control")
    require(
        elapsed_moves_height(2036) != adopted_cases(2036)["point-2027-2036"], "clock was adopted"
    )
    require(conclusions_are_oughts("conclusion") != table["fed-memo"], "ought control was adopted")
    require(surface_radius(0.25, 0) == surface_radius(0.25, 12) == 0.75, "sample moved radius")
    require(corpus_fits(0.25, 12) != surface_radius(0.25, 12), "fit control collapsed")
    positions = instance_positions("fed", ("memo", "later memo", "caption"))
    require(len({item[1] for item in positions}) == 3, "instances merged")
    require(len({item[0] for item in positions}) == 1, "cluster lost its content")
    require(combined_height("low", "high") is None, "practical difficulty was averaged")
    require(averaged_height(0.1, 0.9) == 0.5, "average control disappeared")
    require(combined_height("low", "high") != averaged_height(0.1, 0.9), "average was adopted")

    reject_stale("M31", current)
    reject_stale("decision021", decision)
    reject_stale("capture", capture)
    broken = current + " Conclusions are oughts."
    try:
        reject_stale("injected", broken)
    except SystemExit:
        pass
    else:
        raise SystemExit("stale conclusion reading escaped")
    clocked = current + " Elapsed time moves height."
    try:
        reject_stale("injected-clock", clocked)
    except SystemExit:
        pass
    else:
        raise SystemExit("stale clock reading escaped")
    fitted = current + " The corpus fits the surface."
    try:
        reject_stale("injected-fit", fitted)
    except SystemExit:
        pass
    else:
        raise SystemExit("stale corpus-fit reading escaped")
    # Naming the defeated reading, and the preserved historical clause, stay allowed.
    reject_stale(
        "defeated", "The Fed-memo correction defeats the assumption that conclusions are oughts."
    )
    reject_stale("history", historical)
    print(
        json.dumps({"status": "PASS_PRIMITIVE_AXES_CORPUS_20261001", "whole_model_proved": False})
    )


if __name__ == "__main__":
    main()
