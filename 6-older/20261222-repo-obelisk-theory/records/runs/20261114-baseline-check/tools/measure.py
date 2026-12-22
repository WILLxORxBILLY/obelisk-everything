#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Recall of check_baseline.py on the superseded corpus (tracker #229; agent-written by ratchet, 2026-11-14).

Each passage of theory/history/CARRIERS-superseded-20261114.md (the 123 passages TC-045 replaced) and each line of
theory/history/CURRENT-POSITION-superseded.md (the approved-text lines earlier change records replaced) is planted, one
at a time, as its own paragraph directly under the title of a scratch copy of a current zone (theory/decisions.md by
default; nothing on disk is changed: the copy is in memory), and scanned with the check's own functions and
theory/superseded-pictures.json. A passage counts as flagged when at least one ENDED PICTURE finding falls on its
planted lines. Writes recall-carriers.tsv and recall-approved.tsv next to this folder's RESULTS.md and prints the
totals.

Usage: python3 records/runs/20261114-baseline-check/tools/measure.py [ZONE]
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
RUN = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / ".github/scripts"))
import check_baseline as cb  # noqa: E402


def carrier_passages():
    lines = (ROOT / "theory/history/CARRIERS-superseded-20261114.md").read_text(encoding="utf-8").split("\n")
    out, i = [], 0
    while i < len(lines):
        m = re.match(r"^\*\*([^*]+?)\.\*\*(\s+Ended or reworded.*)?\s*$", lines[i])
        if m:
            j = i + 1
            while not lines[j].startswith("```"):
                j += 1
            fence = re.match(r"^(`{3,})", lines[j]).group(1)
            k = j + 1
            while not (lines[k].startswith(fence) and lines[k].strip() == fence):
                k += 1
            out.append((m.group(1), "", "\n".join(lines[j + 1:k])))
            i = k
        i += 1
    return out


def approved_lines():
    text = (ROOT / "theory/history/CURRENT-POSITION-superseded.md").read_text(encoding="utf-8")
    out = []
    for entry in re.split(r"\n(?=## )", text):
        title = entry.split("\n", 1)[0].lstrip("# ").strip()
        ruling = re.search(r"^- \*\*Ruling:\*\*\s*(.*)$", entry, re.M)
        blocks = re.findall(r"```text\n(.*?)\n```", entry, re.S)
        for n, block in enumerate(blocks, 1):
            key = (re.findall(r"\b(?:W-\d{3}|S\d+|TC-\d{3})\b", ruling.group(1)) or ["?"])[0] if ruling else "?"
            out.append((f"{title} #{n}" if len(blocks) > 1 else title, key, block))
    return out


def measure(passages, base_lines, pictures):
    rows = []
    for name, key, passage in passages:
        planted = passage.split("\n")
        lines = base_lines[:1] + [""] + planted + [""] + base_lines[1:]
        first, last = 3, 2 + len(planted)
        paras = cb.paragraphs(list(enumerate(lines, 1)))
        findings = cb.scan_text(paras, pictures, lambda no: str(no))
        hits = sorted({f.picture for f in findings if first <= int(f.where) <= last})
        rows.append((name, key, ",".join(hits), passage.replace("\n", " ")))
    return rows


def main():
    zone = sys.argv[1] if len(sys.argv) > 1 else "theory/decisions.md"
    cfg = json.loads((ROOT / cb.DEFAULT_CONFIG).read_text(encoding="utf-8"))
    rows, _ = cb.load_approvals(ROOT, cfg)
    pictures, problems = cb.load_pictures(ROOT, cfg, rows)
    assert not problems, [str(p) for p in problems]
    base = (ROOT / zone).read_text(encoding="utf-8").split("\n")
    baseline = cb.scan_text(cb.paragraphs(list(enumerate(base, 1))), pictures, str)
    print(f"zone {zone}: {len(baseline)} finding(s) before planting")
    for label, passages, out in (("carriers (TC-045)", carrier_passages(), "recall-carriers.tsv"),
                                 ("approved-text lines", approved_lines(), "recall-approved.tsv")):
        result = measure(passages, base, pictures)
        flagged = sum(1 for r in result if r[2])
        (RUN / out).write_text("passage\truling\tflagged_as\ttext\n" +
                               "\n".join("\t".join(r) for r in result) + "\n", encoding="utf-8")
        print(f"{label}: flagged {flagged} / {len(result)} -> {out}")


if __name__ == "__main__":
    main()
