"""Render the reviewed text and build a deterministic source-only archive."""

from __future__ import annotations

import argparse
import gzip
import hashlib
import io
import json
import tarfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent
EXCLUDED = {"MANIFEST.json", "source.tar.gz", "checks/delivery.json"}


def render() -> None:
    from verify import source_texts

    rows = json.loads((ROOT / "sources/commitments.json").read_text())
    contract = [
        "# Source contract — edition 1.7",
        "",
        "Edition1.7 is issue #441 L3 reconciliation and affected-proof incorporation from baseline 49150e0841a7e4de8ba8c65dd40f6ed315ed75bd. sources/l3-closure/ retains all 115 visible-role records through3451, including summaries, notices and replays; L3R locators and RECONCILIATION.md distinguish original founder turns, assistant proposals and withdrawals. The sealed assistant synthesis is3428;3431 approves publication, not formulas. The separate operator order1552114729579843585 authorizes this pass. The L3 section of INCORPORATION distinguishes representation, conditional proof, hypotheses and unresolved ordinary interfaces. Prior two-lane incorporation and parent-qualified findings remain at their historical scope. The prior L2 packet remains sources/l2-closure/; classification accounts for all 108 retained records, including duplicates and summaries, not 108 founder turns. L2R locators refer to original role/content rows. The L2 assistant closure remains a historical draft; issue #439 authorized that prior pass. sources/l2-closure/RECONCILIATION.md records precedence, prior-source recovery and remaining hypotheses. Every commitment resolves to a hash-checked Unicode span. build.py --quotes produces the complete quotation view.",
        "",
        "L2R2824 makes L2 epistemic activation of commitment. L2R2872 imposes operative 0<L2<=1 and withdraws no-persistent-zero L3; H34516 retains T3=L3 but its NZ policy is superseded. L2R2620/2624 correct axiom, mapped applied ideal, perfect cone surface and imperfect observed scaffold. Spatial conversion costs and maintenance remain hypotheses; exact midpoint is retained unproved. No universal readout or physical bridge is selected. Accepted general finite-stage scope remains, with infinite collections and whole-theory validation unfinished. Current author checks do not constitute independent review of new bytes.",
        "",
        "| Commitment | Source span | Speaker | Chronological status | Scope | Formal object |",
        "|---|---|---|---|---|---|",
    ]
    ledger = [
        "# Revision ledger — edition 1.7",
        "",
        "Each row points to the complete canonical commitment, whose exact source span is executable and hash-checked. The full quotation-bearing chronological view is generated with `build.py --quotes /tmp/obelisk-verbatim-ledger.md`. Timestamp/speaker/status/scope/current disposition are stored once in sources/commitments.json. Superseded text remains in the full dialogue; no earlier result is silently replaced.",
        "",
        "The L2 closure supersedes adoption semantics (L2R2824), operative-zero exceptions and NZ (L2R2872), and ambiguous ideal-representation wording (L2R2620/2624). L2R2882/2884 retains cost-sensitive spatial work, maintenance and exact-midpoint hypotheses and withdraws the assistant cancellation objection. Original turns and preceding context govern; assistant audits, compactions and duplicates are not new founder rulings. Historical proof/review records stay exact; the prior L2 scope is in reviews/l2-439/DISPOSITION.md. Earlier finite-stage approval remains valid. L3R3291 supersedes unassigned interior; L3R3347 settles flush congruence. S2/H4 homothety is historical and fails revised bounds. S9/S10/H9/H10 proves the stated replacement geometry and finite composition; a full semantic discrepancy bridge remains unresolved. Current author disposition is reviews/l3-441/DISPOSITION.md.",
        "",
        "| Commitment | Time (Unix) | Current disposition |",
        "|---|---|---|",
    ]
    for row in rows:
        lo, hi = row["span"]
        contract.append(
            f"| {row['id']} | {row['source']}[{lo}:{hi}] | {row['speaker']} | {row['chronological_status']} | {row['scope']} | {row['formal_location']} |"
        )
        ledger.append(
            f"| {row['id']} | {row['timestamp']} | {row['disposition'].replace('|', '/')} |"
        )
    (ROOT / "SOURCE_CONTRACT.md").write_text("\n".join(contract) + "\n")
    (ROOT / "REVISION_LEDGER.md").write_text("\n".join(ledger) + "\n")
    from manuscript import document

    (ROOT / "REPORT.html").write_text(document(ROOT))
    # Evaluate all sources during regeneration; malformed archives/spans fail verification.
    source_texts(ROOT)


def quotes(output: Path) -> None:
    from verify import source_texts

    texts = source_texts(ROOT)
    lines = ["# Complete verbatim commitment view", ""]
    for row in json.loads((ROOT / "sources/commitments.json").read_text()):
        lo, hi = row["span"]
        lines.extend(
            [
                f"## {row['id']}",
                "",
                json.dumps({k: v for k, v in row.items() if k != "span"}, ensure_ascii=False),
                "",
                texts[row["source"]][lo:hi],
                "",
            ]
        )
    output.write_text("\n".join(lines))


def archive() -> None:
    payload = {}
    for path in sorted(ROOT.rglob("*")):
        rel = str(path.relative_to(ROOT))
        if (
            not path.is_file()
            or rel in EXCLUDED
            or any(
                part in {"__pycache__", ".ruff_cache", ".mypy_cache", ".venv", ".lake", ".uv-cache"}
                for part in path.parts
            )
        ):
            continue
        if path.is_symlink():
            raise ValueError("source archive refuses symlinks")
        payload[rel] = hashlib.sha256(path.read_bytes()).hexdigest()
    manifest = {
        "edition": "1.7",
        "files": payload,
        "excluded_delivery_envelopes": sorted(EXCLUDED),
        "archive_prefix": ROOT.name,
    }
    (ROOT / "MANIFEST.json").write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n")
    stream = io.BytesIO()
    with tarfile.open(fileobj=stream, mode="w", format=tarfile.PAX_FORMAT) as tar:
        for name in sorted(["MANIFEST.json"] + list(payload)):
            data = (ROOT / name).read_bytes()
            info = tarfile.TarInfo(ROOT.name + "/" + name)
            info.size = len(data)
            info.mode = 0o644
            info.mtime = 0
            tar.addfile(info, io.BytesIO(data))
    with (ROOT / "source.tar.gz").open("wb") as output:
        with gzip.GzipFile(filename="", fileobj=output, mode="wb", mtime=0) as compressed:
            compressed.write(stream.getvalue())
    print(
        json.dumps(
            {
                "payload_files": len(payload),
                "archive_sha256": hashlib.sha256((ROOT / "source.tar.gz").read_bytes()).hexdigest(),
            }
        )
    )


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--render", action="store_true")
    parser.add_argument("--archive", action="store_true")
    parser.add_argument(
        "--quotes", type=Path, help="render full verbatim source rows to the chosen output"
    )
    args = parser.parse_args()
    if args.quotes:
        quotes(args.quotes)
    if args.render:
        render()
    if args.archive:
        archive()


if __name__ == "__main__":
    main()
