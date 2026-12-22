"""Reject missing reports, nonstandard dependencies, shortcuts or unchecked declarations."""
import re
import sys
from pathlib import Path

source, log = [Path(p).read_text() for p in sys.argv[1:]]
if re.search(r'\b(sorry|admit|native_decide|unsafe|extern|axiom)\b', source):
    raise SystemExit("Unchecked keyword")
theorems = re.findall(r'(?m)^theorem\s+(\S+)', source)
requests = re.findall(r'(?m)^#print axioms\s+(\S+)', source)
if not theorems or requests != theorems:
    raise SystemExit("Axiom reports do not cover all theorems")
allowed = {'propext', 'Classical.choice', 'Quot.sound'}
reports = []
for line in log.splitlines():
    match = re.fullmatch(r"'([^']+)' (?:depends on axioms: \[([^\]]+)\]|does not depend on any axioms)", line)
    if not match:
        raise SystemExit("Unexpected Lean output: " + line)
    if match[2] and not set(match[2].split(', ')) <= allowed:
        raise SystemExit("Nonstandard dependency: " + line)
    reports.append(match[1].split('.')[-1])
if reports != theorems:
    raise SystemExit("Missing report or wrong theorem name")
print(f"Checked {len(theorems)} theorem reports")
