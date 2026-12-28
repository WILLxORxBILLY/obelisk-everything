"""Check reconciliation coverage and exact primary-record reconstruction.

These checks account for evidence. Independent source/mathematical review checks
meaning; equality of IDs and hashes does not prove incorporation or a theorem.
"""

from __future__ import annotations

import copy
import hashlib
import json
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[1]


def read(root: Path, name: str) -> Any:
    return json.loads((root / name).read_text())


def validate(root: Path, data: dict[str, Any] | None = None) -> dict[str, int]:
    parent = read(root, "sources/reconciliation/FINAL-ADJUDICATIONS.json")
    data = data if data is not None else read(root, "INCORPORATION.json")
    interfaces = {row["id"]: row for row in data["interfaces"]}
    originals = {row["id"]: row for row in data["original_findings"]}
    followups = {row["id"]: row for row in data["followups"]}
    assert len(interfaces) == len(data["interfaces"]) == 23
    assert len(originals) == len(data["original_findings"]) == 88
    assert len(followups) == len(data["followups"]) == 13
    for row in parent["shared_interfaces"]:
        item = interfaces[row["interface_id"]]
        assert item["parent_status"] == row["joint_status"]
        assert item["parent_member_findings"] == row["member_findings"]
        assert item["current_disposition"] and item["reviewer_evidence"]
        for destination in item["destinations"]:
            file, _, anchor = destination.partition("#")
            text = (root / file).read_text()
            assert not anchor or "## " + anchor.upper() in text
    for row in parent["original_finding_adjudications"]:
        key = row["reviewer"] + ":" + row["finding_id"]
        item = originals[key]
        assert item["parent_disposition"] == row["disposition"]
        assert item["qualification"] == row["proposed_resolution"]
        assert item["interfaces"] and all(
            key in interfaces[i]["parent_member_findings"] for i in item["interfaces"]
        )
    for row in parent["followup_dispositions"]:
        item = followups[row["id"]]
        assert item["resolution"] == row["resolution"]
        assert item["parent_qualification"] == row["parent_qualification"]
        assert item["interfaces"] and set(item["interfaces"]) <= set(interfaces)
    obligations = {row["id"] for row in read(root, "OBLIGATIONS.json")["obligations"]}
    assert {"reconciled-" + key for key in interfaces} <= obligations
    return dict(
        interfaces=len(interfaces), original_findings=len(originals), followups=len(followups)
    )


def validate_l2(root: Path, data: dict[str, Any] | None = None) -> dict[str, int]:
    """Exact accounting of originals versus summaries/replays, not a fidelity verdict."""
    rows = [
        json.loads(line)
        for line in (root / "sources/l2-closure/visible-session-records.jsonl")
        .read_text()
        .splitlines()
    ]
    classification = read(root, "sources/l2-closure/classification.json")["records"]
    assert len(rows) == len(classification) == 108
    assert [r["id"] for r in rows] == [r["id"] for r in classification]
    data = data if data is not None else read(root, "INCORPORATION.json")
    seen: dict[tuple[str, str], int] = {}
    unique = set()
    for row, entry in zip(rows, classification, strict=True):
        digest = hashlib.sha256(row["content"].encode()).hexdigest()
        assert digest == row["content_sha256"] == entry["content_sha256"]
        assert entry["role"] == row["role"] and entry["record_kind"] == row["record_kind"]
        key = (row["role"], digest)
        assert entry["duplicate_of"] == seen.get(key)
        if row["record_kind"] != "visible_dialogue":
            assert entry["status"] == row["record_kind"] and entry["group"] is None
        elif key in seen:
            assert entry["status"] == "retained_duplicate"
        else:
            assert entry["status"] == (
                "founder_turn" if row["role"] == "user" else "assistant_context"
            )
            unique.add(row["id"])
        seen.setdefault(key, row["id"])
    groups = data["l2_closure"]
    covered = [i for g in groups for i in g["source_rows"]]
    assert len(covered) == len(set(covered)) and set(covered) == unique
    for group in groups:
        assert group["disposition"] and group["destinations"]
        for i in group["source_rows"]:
            assert next(e for e in classification if e["id"] == i)["group"] == group["id"]
        for destination in group["destinations"]:
            file, _, anchor = destination.partition("#")
            text = (root / file).read_text()
            assert not anchor or "## " + anchor.upper() in text
    commitments = read(root, "sources/commitments.json")
    assert {int(c["source"][3:]) for c in commitments if c["source"].startswith("L2R")} == unique
    provenance = read(root, "sources/l2-closure/provenance.json")
    closure = (root / "sources/l2-closure/L2-research-full-closing-draft.md").read_bytes()
    assert hashlib.sha256(closure).hexdigest() == provenance["closing_sha256"]
    assert closure.decode() == next(r["content"] for r in rows if r["id"] == 2922)
    assert provenance["closing_row_id"] == provenance["latest_visible_row_id"] == 2922
    assert next(r for r in rows if r["id"] == 2922)["role"] == "assistant"
    return dict(
        retained_records=len(rows),
        unique_visible_records=len(unique),
        disposition_groups=len(groups),
    )


def validate_l3(root: Path, data: dict[str, Any] | None = None) -> dict[str, int]:
    rows = [
        json.loads(line)
        for line in (root / "sources/l3-closure/visible-session-records.jsonl")
        .read_text()
        .splitlines()
    ]
    entries = read(root, "sources/l3-closure/classification.json")["records"]
    data = data if data is not None else read(root, "INCORPORATION.json")
    assert len(rows) == len(entries) == 115
    seen: dict[tuple[str, str], int] = {}
    unique = set()
    for row, entry in zip(rows, entries, strict=True):
        assert row["id"] == entry["id"] and row["role"] == entry["role"]
        assert row["classification"] == entry["classification"]
        digest = hashlib.sha256(row["content"].encode()).hexdigest()
        assert digest == row["content_sha256"] == entry["content_sha256"]
        key = (row["role"], digest)
        assert entry["same_role_content_predecessor"] == seen.get(key)
        if row["classification"] != "visible-dialogue":
            assert entry["status"] == row["classification"] and entry["group"] is None
        elif key in seen:
            assert entry["status"] == "retained_repeat"
        else:
            assert entry["status"] == (
                "founder_turn" if row["role"] == "user" else "assistant_context"
            )
            unique.add(row["id"])
        seen.setdefault(key, row["id"])
    groups = data["l3_closure"]
    covered = [i for g in groups for i in g["source_rows"]]
    assert len(covered) == len(set(covered)) and set(covered) == unique
    commitments = read(root, "sources/commitments.json")
    assert {int(c["source"][3:]) for c in commitments if c["source"].startswith("L3R")} == unique
    for group in groups:
        assert group["disposition"] and group["destinations"]
        for ident in group["source_rows"]:
            assert next(e for e in entries if e["id"] == ident)["group"] == group["id"]
        for destination in group["destinations"]:
            file, _, anchor = destination.partition("#")
            assert not anchor or "## " + anchor.upper() in (root / file).read_text()
    seal = (root / "sources/l3-closure/published-seal.md").read_bytes()
    assert (
        hashlib.sha256(seal).hexdigest()
        == "44dff16677243fa6afc08b0bf6527b6ddaece891817e4f2007e76e8fb0788049"
    )
    closure = next(r for r in rows if r["id"] == 3428)
    assert closure["role"] == "assistant"
    assert (
        closure["content"]
        == (root / "sources/l3-closure/L3-research-full-closing-draft.md").read_text()
    )
    assert seal.decode().strip() in closure["content"]
    assert next(r for r in rows if r["id"] == 3431)["platform_message_id"] == "1552113107189366856"
    assert next(r for r in rows if r["id"] == 3451)["role"] == "assistant"
    assert data["l3_claims"]
    for claim in data["l3_claims"]:
        assert claim["represented_formalized"] and claim["proved_under_assumptions"]
        assert claim["retained_hypothesis"] and claim["unresolved_interface"]
        for destination in claim["destinations"]:
            assert (root / destination.partition("#")[0]).is_file()
    return {"l3_retained": len(rows), "l3_unique": len(unique), "l3_claims": len(data["l3_claims"])}


def validate_correction(root: Path, data: dict[str, Any] | None = None) -> dict[str, int]:
    data = read(root, "INCORPORATION.json") if data is None else data
    correction = data["governing_correction"]
    quote = "We have no need to model the interior of the cone. It’s all theoretical an imaginary"
    assert correction["source"] == "C-F443" and correction["same_take"] is True
    assert correction["quote"] == quote
    assert (
        correction["url"]
        == "https://discord.com/channels/1544765860248555600/1544765940355567696/1552142560271667271"
    )
    source = (root / "sources/founder-correction-443.md").read_text()
    assert quote in source and correction["url"] in source
    for claim in data["l3_claims"]:
        if claim["id"] in {"interior", "interior-l3-discrepancy"}:
            assert "WITHDRAWN" in claim["unresolved_interface"]
    return {"governing_corrections": 1}


def reconstruct(root: Path) -> dict[str, list[dict[str, Any]]]:
    mapping = read(root, "sources/reconciliation/snapshot-reconstruction-map.json")
    result = {}
    for lane, info in mapping["lanes"].items():
        rows = []
        for entry in info["row_order_and_mapping"]:
            source = read(root, entry["canonical"]["file"])
            candidates = (
                [x["record"] for x in source if x["lane"] == lane]
                if isinstance(source, list)
                else source["records"]
            )
            record = copy.deepcopy(next(x for x in candidates if x["id"] == entry["id"]))
            assert hashlib.sha256(record["content"].encode()).hexdigest() == entry["content_sha256"]
            for key in entry["remove_fields"]:
                del record[key]
            record.update(entry["metadata_patch"])
            rows.append(record)
        assert len(rows) == info["row_count"]
        result[lane] = rows
    return result


def main() -> None:
    counts = validate(ROOT)
    counts.update(validate_l2(ROOT))
    counts.update(validate_l3(ROOT))
    counts.update(validate_correction(ROOT))
    rows = reconstruct(ROOT)
    counts["reconstructed_records"] = sum(map(len, rows.values()))
    failures = []
    original = read(ROOT, "INCORPORATION.json")
    broken_correction = copy.deepcopy(original)
    broken_correction["governing_correction"]["quote"] = "Interior modeling is required"
    try:
        validate_correction(ROOT, broken_correction)
    except AssertionError:
        failures.append("replaced_governing_correction")
    else:
        raise AssertionError("replaced correction survived")
    for mutate in ("omission", "summary-as-ruling"):
        broken = copy.deepcopy(original)
        if mutate == "omission":
            broken["l3_closure"][0]["source_rows"].pop()
        else:
            summary = next(
                e["id"]
                for e in read(ROOT, "sources/l3-closure/classification.json")["records"]
                if e["status"] == "compaction-summary"
            )
            broken["l3_closure"][0]["source_rows"][0] = summary
        try:
            validate_l3(ROOT, broken)
        except AssertionError:
            failures.append("L3_" + mutate)
        else:
            raise AssertionError("L3 omission survived")
    broken_l2 = copy.deepcopy(original)
    broken_l2["l2_closure"][0]["source_rows"].pop()
    try:
        validate_l2(ROOT, broken_l2)
    except AssertionError:
        failures.append("omitted_L2_source_record")
    else:
        raise AssertionError("L2 omission survived")
    for field in ["interfaces", "original_findings", "followups"]:
        broken = copy.deepcopy(original)
        broken[field].pop()
        try:
            validate(ROOT, broken)
        except (AssertionError, KeyError):
            failures.append("omitted_" + field)
        else:
            raise AssertionError("omission survived: " + field)
    broken = copy.deepcopy(original)
    broken["original_findings"][0]["parent_disposition"] = "unqualified_reviewer_allegation"
    try:
        validate(ROOT, broken)
    except (AssertionError, KeyError):
        failures.append("replaced_parent_adjudication")
    else:
        raise AssertionError("parent correction substitution survived")
    print(
        json.dumps(dict(status="PASS_RECONCILIATION_ACCOUNTING", counts=counts, rejected=failures))
    )


if __name__ == "__main__":
    main()
