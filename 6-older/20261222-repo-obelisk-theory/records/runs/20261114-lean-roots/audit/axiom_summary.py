# SPDX-License-Identifier: MIT
"""Summarise a reproduce.sh log (tracker #222). Agent-written 2026-11-14 (alpha-trion).

Usage: python3 axiom_summary.py <log>   (prints the summary; exit 1 if any report names an axiom other than
propext, Classical.choice and Quot.sound, if any line reports an error, or if the log lacks the final 'reproduce: done').
It counts, per group section of the log (the lines `== group <g>: ...`), the `#print axioms` results, and lists the
`lake build` job counts and the warning count.
"""

from __future__ import annotations

import hashlib
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

STANDARD = {"propext", "Classical.choice", "Quot.sound"}


def main(path: str) -> int:
    data = Path(path).read_bytes()
    text = data.decode("utf-8", "replace")
    group = "roots"
    per_group: dict[str, Counter] = defaultdict(Counter)
    bad: list[str] = []
    reports: Counter = Counter()
    builds = re.findall(r"Build completed successfully(?: \((\d+) jobs\))?", text)
    errors = [line for line in text.splitlines() if re.match(r"^(error|✖)|: error[: ]", line)]
    warnings = len(re.findall(r"^(?:⚠|warning:)|: warning:", text, re.MULTILINE))
    current_report = None
    pending = ""
    for line in text.splitlines():
        m = re.match(r"^== group (\S+):", line)
        if m:
            group = m.group(1)
            continue
        m = re.match(r"^axiom-report \[(\S+)\] \S+: (\S+)", line)
        if m:
            current_report = m.group(2)
            reports[group] += 1
            continue
        if pending:
            pending += " " + line.strip()
            if "]" not in line:
                continue
            line, pending = pending, ""
        elif re.search(r"' depends on axioms: \[", line) and "]" not in line:
            pending = line
            continue
        m = re.search(r"' depends on axioms: \[(.*)\]", line)
        if m:
            names = {a.strip() for a in m.group(1).split(",") if a.strip()}
            per_group[group][tuple(sorted(names))] += 1
            if not names <= STANDARD:
                bad.append(f"{current_report}: {line.strip()}")
            continue
        if re.search(r"' does not depend on any axioms", line):
            per_group[group][()] += 1
    print(f"log: {path}")
    print(f"sha256: {hashlib.sha256(data).hexdigest()}")
    print(f"lake build completions: {len(builds)}; jobs: {', '.join(b or '?' for b in builds)}")
    print(f"warning lines: {warnings}; error lines: {len(errors)}")
    total = Counter()
    for g in ("core", "instrument", "candidate", "history"):
        c = per_group.get(g, Counter())
        total.update(c)
        n = sum(c.values())
        detail = "; ".join(f"{'none' if not k else ', '.join(k)}: {v}" for k, v in sorted(c.items(), key=lambda kv: (-kv[1], kv[0])))
        print(f"[{g}] reports run: {reports[g]}; declarations printed: {n} ({detail})")
    print(f"all groups: {sum(total.values())} declarations; " + "; ".join(
        f"{'none' if not k else ', '.join(k)}: {v}" for k, v in sorted(total.items(), key=lambda kv: (-kv[1], kv[0]))))
    # The axiom gate's own announcement line names sorryAx (since review-222); it is not a result.
    sorry_lines = sum(1 for line in text.splitlines()
                      if not line.startswith("axiom-gate:") and re.search(r"declaration uses 'sorry'|sorryAx", line))
    print(f"lines naming sorry or sorryAx: {sorry_lines}")
    if sorry_lines:
        bad.append(f"{sorry_lines} lines name sorry or sorryAx")
    print(f"non-standard axioms: {len(bad)}")
    for b in bad:
        print("  " + b)
    done = "reproduce: done" in text
    print(f"final line 'reproduce: done' present: {done}")
    for e in errors[:20]:
        print("  error: " + e)
    return 0 if (not bad and not errors and done) else 1


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1]))
