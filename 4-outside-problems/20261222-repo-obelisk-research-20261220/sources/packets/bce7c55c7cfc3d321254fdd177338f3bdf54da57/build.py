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
        "# Source contract — edition 2.0",
        "",
        "Edition2.0 continues the product research on issue #450. Issue #465 reconciles six later ideate lanes into this map: height is inverse falsifiability, H1's formulas stay, and base-plane placement and real-axiom surface derivation remain unbuilt. Issue #484 reconciles the September 30 geometry dialogue: the local outline is the 45° primitive, the cylinder's semantic label is withdrawn and the shape remains an optional bolt-on, and two conditional outer cones are in M26 and I3. The dialogue's dispositions are in sources/geometry-20260930/DISPOSITION.md. The published seal is preserved and is not edited. Edition1.9 remains the prior treatment of C-F443 and the three September23 seals. Will states that the cone/interior is theoretical and requires no interior model. M21 records that quote. Original L2/L3 sources, seals and previous reviews remain unchanged. Hermes41779 adopted concrete/abstract × instrumental/terminal; that pair is historical. Ideate5647 withdraws the bottom pin; the centroid family and the flawed study's limited signal are connected in M24–M29 and I1–I6. Every prior commitment still resolves to a hash-checked Unicode span. The surface-placement dialogue is incorporated in M20, M24 and M30. reviews/surface-placement-484/SEAL.md accepts that correction. Issue #489 supersedes the LA4106 exclusion clause for a fixed author-supplied axiom. Contradictory essays stay in the observed scaffold. Acceptance of that delta is pending. Issue #494 connects the primitive axes and corpus-first sampling. The current primitive vocabulary is the operative axiom, material/constitutive, local/global, input/output, and expression/content/instance. Acceptance of that connected delta is pending.",
        "",
        "L2R2824 makes L2 epistemic activation of commitment. L2R2872 imposes operative 0<L2<=1 and withdraws no-persistent-zero L3; H34516 retains T3=L3 but its NZ policy is superseded. L2R2620/2624 correct axiom, mapped applied ideal, perfect cone surface and imperfect observed scaffold. Spatial conversion costs and maintenance remain hypotheses; exact midpoint is retained unproved. No universal readout or physical bridge is selected. Accepted general finite-stage scope remains, with infinite collections and whole-theory validation unfinished. Current author checks do not constitute independent review of new bytes.",
        "",
        "| Commitment | Source span | Speaker | Chronological status | Scope | Formal object |",
        "|---|---|---|---|---|---|",
    ]
    ledger = [
        "# Revision ledger — edition 2.0",
        "",
        "Each row points to the complete canonical commitment, whose exact source span is executable and hash-checked. The full quotation-bearing chronological view is generated with `build.py --quotes /tmp/obelisk-verbatim-ledger.md`. Timestamp/speaker/status/scope/current disposition are stored once in sources/commitments.json. Superseded text remains in the full dialogue; no earlier result is silently replaced.",
        "",
        "The L2 closure supersedes adoption semantics (L2R2824), operative-zero exceptions and NZ (L2R2872), and ambiguous ideal-representation wording (L2R2620/2624). L3R3291 retains comprehensive interior/frontier explanation; C-F443 now explicitly denies a required interior subsystem. S9/H10 retains the legitimate fixed-reference scaffold composition inside its shared-rim premises, which are not a current mandatory envelope. Issue #484's geometry dispositions and operator corrections are in sources/geometry-20260930/. The interrupted interior-inventory/dynamics work is withdrawn and preserved in the operator residue, not promoted by its successful component checks. The former second C6 is C7 in current references; historical source labels remain unchanged. Static S11/A13/C8 results retain only their independent theoretical scope. The surface-placement acceptance seal is reviews/surface-placement-484/SEAL.md. October 1 dispositions are in sources/axiom-fixed-height-20261001/. Acceptance of that delta is pending. Issue #494 dispositions are in sources/primitive-axes-corpus-20261001/. Acceptance of that connected delta is pending. Surface-placement dispositions are in sources/surface-placement-20260930/.",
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
        "edition": "2.0",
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
