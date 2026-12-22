#!/usr/bin/env python3
"""tracker #149, row 51: check that tc032Refresh, tc034Refresh, tc036Refresh and tc037Refresh are refresh blocks of the
same kind as the ones already on the render-guard allow-list. Read-only: reads the contract, theory/THEORY.md (working
tree and git history), theory/APPROVALS.jsonl and the named records. Writes nothing.

Run: python3 records/runs/20261111-check-configuration/verify_refresh_blocks.py
"""
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
CONTRACT = json.loads((ROOT / ".github/scripts/research_contract.current-edition.json").read_text())
FROZEN = json.loads((ROOT / ".github/scripts/research_contract.json").read_text())
LISTED = ['theoryClarification', 'proofStatusCorrection', 'tc020CarrierRefresh', 'tc022CarrierRefresh',
          'tc023Refresh', 'tc025Refresh', 'tc026tc027Refresh', 'tc028Refresh']
NEW = ['tc032Refresh', 'tc034Refresh', 'tc036Refresh', 'tc037Refresh']
HEADINGS = CONTRACT['tc020CarrierRefresh'].get('headings', {})


def sha(data):
    return hashlib.sha256(data if isinstance(data, bytes) else data.encode()).hexdigest()


def sections(text):
    # Same rule as check_research.mjs: '## heading' up to the next '## ' or the end, trimmed.
    return {m.group(1): m.group(0).strip() for m in re.finditer(r'^## ([^\n]+)\n.*?(?=^## |\Z)', text, re.M | re.S)}


def git(*args):
    return subprocess.run(['git', *args], cwd=ROOT, capture_output=True, text=True)


def approvals():
    ids = set()
    for line in (ROOT / 'theory/APPROVALS.jsonl').read_text().splitlines():
        if line.strip():
            row = json.loads(line)
            ids.add(row.get('key', ''))
    return ids


failures = []


def check(ok, message):
    print(('ok   ' if ok else 'FAIL ') + message)
    if not ok:
        failures.append(message)


order = [k for k, v in CONTRACT.items() if isinstance(v, dict) and v.get('bindsTheoryText') is True]
check(order == LISTED + NEW, f'marked blocks in key order are the listed ones followed by the four new: {order}')
reference_keys = set(CONTRACT['tc028Refresh']) - {'scope'}
current = (ROOT / 'theory/THEORY.md').read_text()
approval_ids = approvals()

# The digest each frozen heading had before each block: walk the chain in key order, as the checker does.
digest = dict(FROZEN['theorySections'])
previous_whole = CONTRACT['tc028Refresh']['theorySha256']['successor']
for name in LISTED:
    for h, d in CONTRACT[name].get('sections', {}).items():
        digest[h] = d
for name in NEW:
    block = CONTRACT[name]
    print(f'\n== {name}')
    check(reference_keys <= set(block), f'carries every key of tc028Refresh except scope: missing {sorted(reference_keys - set(block))}')
    check(not (set(block) - reference_keys - {'scope', 'note'}), f'no keys beyond those of tc028Refresh plus a note: {sorted(set(block) - reference_keys)}')
    check('records hashes only and adopts nothing' in block['authority'], 'authority says it records hashes only and adopts nothing')
    for w in sorted(set(re.findall(r'W-0\d\d', block['authority']))):
        check(w in approval_ids, f'authority cites {w}, which is in theory/APPROVALS.jsonl')
    for path in [p.strip() for p in (block['record'] + ';' + block['change']).split(';') if p.strip()]:
        check((ROOT / path).is_file(), f'record/change file exists: {path}')
    check(git('cat-file', '-e', block['sourceCommit'] + '^{commit}').returncode == 0, f'sourceCommit {block["sourceCommit"]} is a commit')
    check(block['theorySha256']['predecessor'] == previous_whole, 'theorySha256.predecessor is the previous block\'s successor')
    previous_whole = block['theorySha256']['successor']
    for h, d in block['predecessorSections'].items():
        check(h in FROZEN['theorySections'], f'section key is a frozen heading: {h}')
        check(digest.get(h) == d, f'predecessorSections[{h!r}] equals the digest in force before this block')
    check(set(block['predecessorSections']) == set(block['sections']), 'predecessorSections and sections name the same headings')
    for h, d in block['sections'].items():
        digest[h] = d
    tm = block['theoryMath']
    check(tm['successor'] == tm['predecessor'] == CONTRACT['tc028Refresh']['theoryMath']['successor'],
          f'theoryMath unchanged across the block and equal to tc028Refresh\'s ({tm["successor"]["count"]} tokens), as its note says')
    # The THEORY.md that the block's successor hash names, from git history (any commit) or the working tree.
    found = None
    for commit in git('log', '--format=%H', '--', 'theory/THEORY.md').stdout.split():
        text = git('show', f'{commit}:theory/THEORY.md').stdout
        if sha(text) == block['theorySha256']['successor']:
            found = (commit[:7], text)
            break
    if found is None and sha(current) == block['theorySha256']['successor']:
        found = ('working tree', current)
    check(found is not None, f'a THEORY.md with the successor sha256 exists ({found[0] if found else "none found"})')
    if found:
        secs = sections(found[1])
        for h, d in block['sections'].items():
            current_heading = HEADINGS.get(h, h)
            check(current_heading in secs and sha(secs[current_heading]) == d,
                  f'sections[{h!r}] is the digest of that file\'s section {current_heading!r}')
        # Every other frozen section is unchanged from the chain's digest: the block moved only what it names.
        others = [h for h in FROZEN['theorySections'] if h not in block['sections']]
        moved = [h for h in others if sha(secs.get(HEADINGS.get(h, h), '')) != digest[h]]
        check(not moved, f'no other frozen section differs at that file: {moved}')

print('\n== the newest block binds the working tree')
check(sha(current) == previous_whole, 'theory/THEORY.md sha256 equals tc037Refresh.theorySha256.successor')
print(f'\n{len(failures)} failure(s)')
sys.exit(1 if failures else 0)
