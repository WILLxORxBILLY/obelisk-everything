# tracker #106: the no-new-content check for TC-029, the clean edition of theory/CURRENT-POSITION.md. Read-only.
#
# It fails (exit 1) unless all of these hold:
#   1. Every sentence of the new file is either word for word a sentence of the old file (it may sit on another line),
#      or listed in manifest.json as 'rewritten' (an old sentence with a superseded clause or a note's framing removed),
#      'new' (a statement of W-038, W-050 or W-052) or 'link' (a broken link replaced by the file's name). For a
#      'rewritten' entry, each named source sentence must exist in the old file, each cited ruling in APPROVALS.jsonl,
#      and every word the new sentence has that its sources lack must occur in the sources' old lines, in the cited
#      rulings' rows of APPROVALS.jsonl, or in the change records those rows bind. For a 'new' entry, the ruling must be
#      one of the three, and every word must occur in that ruling's row (words found only elsewhere in the old file are
#      listed). For a 'link' entry, the inserted words must occur in the source line or in the brief's own instruction.
#      For a 'marked' entry (W-069), the new sentence must be exactly its lead-in 'marker', a space and the named old
#      sentence word for word, and every word of the lead-in must occur in the old lines it names ('marker_from').
#   2. Every ruling tag of the new file names keys that occur in the old file, or W-038, W-050, W-052.
#   3. Every sentence of the old file is in the new file word for word, or its whole old line is in the history file
#      word for word, inside the entry for that line number.
#   4. Every old line that is not identical at its place in the new file has a history entry "## Line N" whose code
#      block is that line byte for byte, and whose Ruling field quotes Will's words exactly as APPROVALS.jsonl has them.
#   5. Every manifest entry is used, and every removed duplicate's kept copy is in the new file.
# Usage: python3 -I check_no_new_content.py <repository root> <old CURRENT-POSITION.md>
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from sentences import file_units, tag_keys, words  # noqa: E402

root = Path(sys.argv[1])
old_text = Path(sys.argv[2]).read_text(encoding="utf-8")
new_text = (root / "theory/CURRENT-POSITION.md").read_text(encoding="utf-8")
hist_text = (root / "theory/history/CURRENT-POSITION-superseded.md").read_text(encoding="utf-8")
brief = (HERE / "brief.md").read_text(encoding="utf-8")
manifest = json.loads((HERE / "manifest.json").read_text(encoding="utf-8"))["entries"]
approvals = {}
for line in (root / "theory/APPROVALS.jsonl").read_text(encoding="utf-8").splitlines():
    if line.strip():
        row = json.loads(line)
        approvals.setdefault(row["key"], row)  # the ruling row, not a later correction row
NEW_RULINGS = {"W-038", "W-050", "W-052"}

old_lines = old_text.split("\n")
new_lines = new_text.split("\n")
old_units = file_units(old_text)
new_units = file_units(new_text)
old_sentences = {u for _, k, u in old_units if k == "sentence"}
new_sentences = {u for _, k, u in new_units if k == "sentence"}
failures = []


def fail(message):
    failures.append(message)


def ruling_text(key):
    """The ruling's row in APPROVALS.jsonl and the change record it binds (its 'tc' or a TC file in 'binding')."""
    row = approvals[key]
    text = json.dumps(row, ensure_ascii=False)
    for tc in set(re.findall(r"TC-\d{3}", text)):
        for path in (root / "theory/changes").glob(f"{tc}-*.md"):
            text += "\n" + path.read_text(encoding="utf-8")
    return text


def source(line, opening):
    found = [u for n, k, u in old_units if n == line and k == "sentence" and u.startswith(opening)]
    if len(found) != 1:
        fail(f"manifest source not found exactly once: old line {line} starting {opening!r} ({len(found)} found)")
        return None
    return found[0]


# 1. every sentence of the new file
by_text = {}
for e in manifest:
    by_text.setdefault(e["new"], []).append(e)
used = set()
counts = {"kept": 0, "kept, moved to another line": 0, "rewritten": 0, "marked": 0, "new": 0, "link": 0}
report = []
for n, kind, u in new_units:
    if kind == "tag":
        extra = tag_keys(u) - tag_keys(" ".join(t for _, k, t in old_units if k == "tag")) \
            - set(re.findall(r"\bW-\d{3}\b|\bS\d{1,3}\b|\bC\d\d\b|\bM\d+\b", old_text)) - NEW_RULINGS
        if extra:
            fail(f"new line {n}: tag {u} names keys not in the old file: {sorted(extra)}")
        continue
    if u in old_sentences:
        same_line = any(m == (n if n < 271 else (n - 8 if n > 279 else 271)) and t == u for m, k, t in old_units)
        counts["kept" if same_line else "kept, moved to another line"] += 1
        continue
    entries = [e for e in by_text.get(u, []) if e["line"] == n]
    if len(entries) != 1:
        fail(f"new line {n}: sentence is not in the old file and not in the manifest: {u[:120]!r}")
        continue
    e = entries[0]
    used.add(id(e))
    for key in e["rulings"]:
        if key not in approvals:
            fail(f"new line {n}: ruling {key} not in APPROVALS.jsonl")
    if e["kind"] == "rewritten":
        sources = [source(a, b) for a, b in e["from"]]
        if not e["rulings"] or None in sources:
            fail(f"new line {n}: rewritten sentence needs a ruling and existing sources")
            continue
        vocabulary = set(words(" ".join(old_lines[a - 1] for a, _ in e["from"])))
        for key in e["rulings"]:
            vocabulary |= set(words(ruling_text(key)))
        inserted = set(words(u)) - set(words(" ".join(sources)))
        missing = sorted(inserted - vocabulary)
        if missing:
            fail(f"new line {n}: words found in neither the sources' lines nor the cited rulings: {missing}")
        report.append(f"  rewritten, new line {n}, from old line(s) {sorted({a for a, _ in e['from']})}, "
                      f"ruling(s) {', '.join(e['rulings'])}; words added: {sorted(inserted) or 'none'}")
        counts["rewritten"] += 1
    elif e["kind"] == "new":
        if len(e["rulings"]) != 1 or e["rulings"][0] not in NEW_RULINGS:
            fail(f"new line {n}: a new statement must cite exactly one of {sorted(NEW_RULINGS)}")
            continue
        key = e["rulings"][0]
        row_words = set(words(ruling_text(key)))
        outside = sorted(set(words(u)) - row_words)
        not_old = [w for w in outside if w not in set(words(old_text))]
        if not_old:
            fail(f"new line {n}: words in neither {key}'s row nor the old file: {not_old}")
        report.append(f"  new, line {n}, {key} (Will: {approvals[key]['verbatim']!r}); words not in {key}'s row "
                      f"but in the old file: {outside or 'none'}")
        counts["new"] += 1
    elif e["kind"] == "marked":
        sources = [source(a, b) for a, b in e["from"]]
        if len(sources) != 1 or sources[0] is None or "W-069" not in e["rulings"]:
            fail(f"new line {n}: a marked sentence needs exactly one existing source and W-069")
            continue
        if u != e["marker"] + " " + sources[0]:
            fail(f"new line {n}: marked sentence is not its lead-in followed by the old sentence word for word")
        missing = sorted(set(words(e["marker"])) - set(words(" ".join(old_lines[a - 1] for a in e["marker_from"]))))
        if missing:
            fail(f"new line {n}: lead-in words not in old line(s) {e['marker_from']}: {missing}")
        report.append(f"  marked, new line {n}, old line {e['from'][0][0]} word for word after the lead-in "
                      f"{e['marker']!r} (W-069)")
        counts["marked"] += 1
    elif e["kind"] == "link":
        sources = [source(a, b) for a, b in e["from"]]
        inserted = set(words(u)) - set(words(" ".join(s for s in sources if s)))
        missing = sorted(inserted - set(words(" ".join(old_lines[a - 1] for a, _ in e["from"]) + brief)))
        if missing:
            fail(f"new line {n}: link fix adds words found in neither the old line nor the brief: {missing}")
        report.append(f"  link, new line {n}; words added: {sorted(inserted)}")
        counts["link"] += 1
    else:
        fail(f"new line {n}: unknown manifest kind {e['kind']}")
for e in manifest:
    if id(e) not in used:
        fail(f"manifest entry for new line {e['line']} matched no sentence: {e['new'][:80]!r}")

# 4. history entries: one per changed line, the line byte for byte, Will's words exact
entries = {}
for m in re.finditer(r"^## Line (\d+) \(§[^)]*\)\n(.*?)\n```text\n(.*?)\n```\n", hist_text, re.S | re.M):
    entries[int(m.group(1))] = (m.group(2), m.group(3))


def new_place(n):
    return n if n < 271 else n + 8


changed = []
for n in range(1, len(old_lines)):
    same = n != 271 and new_place(n) <= len(new_lines) and new_lines[new_place(n) - 1] == old_lines[n - 1]
    if not same:
        changed.append(n)
        if n not in entries:
            fail(f"old line {n} changed but has no history entry")
for n, (fields, text) in entries.items():
    if text != old_lines[n - 1]:
        fail(f"history entry for line {n}: code block is not the old line byte for byte")
    ruling_field = re.search(r"\*\*Ruling:\*\* (.*)", fields)
    if not ruling_field:
        fail(f"history entry for line {n}: no Ruling field")
        continue
    keys = re.findall(r"\b(W-\d{3}) \(Will: ", ruling_field.group(1))
    if not keys or not re.search(r"\*\*Date:\*\* 2026-10-\d\d", fields):
        fail(f"history entry for line {n}: no ruling key with Will's words, or no date")
    for key in keys:
        if f'{key} (Will: "{approvals[key]["verbatim"]}")' not in ruling_field.group(1):
            fail(f"history entry for line {n}: Will's words for {key} are not APPROVALS.jsonl's verbatim")
extra = sorted(set(entries) - set(changed))
if extra:
    fail(f"history entries for lines that did not change: {extra}")

# 3. every old sentence: in the new file, or its line in history
moved = 0
for n, kind, u in old_units:
    if kind == "tag" or u in new_sentences:
        continue
    if n not in entries or u not in entries[n][1]:
        fail(f"old line {n}: sentence in neither the new file nor that line's history entry: {u[:100]!r}")
    else:
        moved += 1

# 5. duplicates: the removed copy's words are kept at the named line
for gone, kept in {140: 33, 146: 118, 150: 19, 154: 120, 245: 152, 247: 122}.items():
    strip = lambda t: t.removeprefix("- ").replace(" [S44]", "").replace(" [S46]", "").replace(" [S48]", "")
    if strip(old_lines[gone - 1]) != strip(new_lines[kept - 1]):
        fail(f"duplicate {gone}: its kept copy at line {kept} differs")

old_count = sum(1 for _, k, _ in old_units if k == "sentence")
new_count = sum(1 for _, k, _ in new_units if k == "sentence")
kept_old = sum(1 for _, k, u in old_units if k == "sentence" and u in new_sentences)
print("tracker #106: no-new-content check for TC-029")
print(f"old file: {old_count} sentences ({len(old_sentences)} distinct); new file: {new_count} sentences "
      f"({len(new_sentences)} distinct)")
print("new-file sentences by origin: " + ", ".join(f"{k} {v}" for k, v in counts.items()))
marked_sources = {e["new"][len(e["marker"]) + 1:] for e in manifest if e["kind"] == "marked"}
in_marked = sum(1 for _, k, u in old_units if k == "sentence" and u in marked_sources and u not in new_sentences)
print(f"old-file sentences: {kept_old} in the new file word for word; {moved} only in the history file as whole units, "
      f"of which {in_marked} also stand word for word in the new file after a W-069 lead-in")
print(f"old lines changed or removed: {len(changed)} ({', '.join(map(str, changed))}); history entries: {len(entries)}")
print("\n".join(report))
if failures:
    print(f"FAIL: {len(failures)} problem(s)")
    print("\n".join("  " + f for f in failures))
    sys.exit(1)
print("PASS: every new sentence is old, a listed rewrite of a named old sentence under a cited ruling, a listed link "
      "fix, or one of the three new statements (W-038, W-050, W-052); every old sentence is in the new file or, with "
      "its whole line, in the history file.")
