#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Keep the repository from sliding back to pictures a ruling has ended (tracker #229).

Agent-written by ratchet, 2026-11-14, on Will's typed direction of 2026-11-14 to the head session, tracker #229: "we
need the whole repo to be on the same page and not regressive and entropic". Bookkeeping and check configuration; it
adopts nothing, selects nothing and states no theory. It reads:

- theory/superseded-pictures.json: each ended picture, its ruling(s), the approved sentence that replaced it, and the
  wording patterns that assert it;
- .github/scripts/baseline_zones.json: the current zones, the entry pages, the dated front pages, the companion files;
- theory/APPROVALS.jsonl and theory/CURRENT-POSITION.md, to verify every ruling key, quote and replacement on every run;
- records/HISTORY-CONVENTION.md describes the exemptions implemented here.

Rules (each failure line starts with BASELINE and says how to fix it):

1. ENDED PICTURE: a line of a current zone asserts an ended picture, outside the exemptions of the convention: a page
   that is history by location (a history/ folder) or opens with "> **History, not current.**"; a paragraph carrying a
   history marker ("(History:" or "*History" / "**History" / "_History"); a section whose heading ends "(history)" or
   begins "History"; the section "Superseded pictures: do not use as current"; a sentence that states the ending (it
   quotes the picture's ruling, or names the ruling's key together with a word of ending such as "withdrawn",
   "replaced", "history", "no longer").
2. ENTRY POINTER / ENTRY CURRENT: an entry page does not point to each required page, or calls "current" a page that
   is history by the convention or whose date is older than the newest dated approval.
3. FRONT DATE: CURRENT.md's "As of" date, or the first date of STATUS.md's top section, is older than the newest dated
   row of theory/APPROVALS.jsonl.
4. SUPERSEDED SECTION: theory/current.md's section "Superseded pictures: do not use as current" must name every picture
   by its ruling key, and every list item there must name a ruling of a picture in the JSON (skipped, with a message,
   while the section does not exist).
5. COMPANION: theory/proofs/lean/ROOTS.json and package/ERAS.json must parse once they exist (skipped while absent).
6. PICTURES / CONFIG: the JSON's keys, quotes and replacement sentences must verify; every pattern must compile; every
   listed zone must exist.

No hash, count or line number is kept anywhere. Exit 0 when nothing fails, 1 otherwise. --report also lists what was
scanned and every exemption that applied.
"""
from __future__ import annotations

import argparse
from datetime import date
import fnmatch
import json
import os
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[2]
DEFAULT_CONFIG = Path(".github/scripts/baseline_zones.json")
CONVENTION = "records/HISTORY-CONVENTION.md"

PAGE_MARKER = "> **History, not current.**"
PARAGRAPH_MARKER = re.compile(r"\((?i:history):|(?<![\w*_])[*_]{1,2}History\b|(?:^|[.;|]\s*)History\s*[:(.]", re.M)
HISTORY_HEADING = re.compile(r"^\s*(?:History\b.*|.*\(history\)\s*)$", re.I)
SUPERSEDED_HEADING = "Superseded pictures: do not use as current"
HEADING = re.compile(r"^(#{1,6})\s+(.*?)\s*#*\s*$")
FENCE = re.compile(r"^\s*(`{3,}|~{3,})")
ITEM = re.compile(r"^\s*(?:[-*+]\s+|\d+[.)]\s+|\|)")
ENDING = re.compile(
    r"\b(?:no\s+longer|withdrawn|withdraws?|withdrew|ended|ends|ending|replaced|replaces|replacing|retired|retires|"
    r"archived|archives|superseded|supersedes|history|historical|is\s+gone|are\s+gone|not\s+part\s+of|"
    r"out\s+of\s+the\s+(?:theory|model|approved\s+text)|does\s+not\s+belong|left\s+the\s+theory|leaves\s+the\s+theory|"
    r"(?:takes?|took|taken)\b[^.;]{0,60}?\bout\b|no\s+meaning|dropped|is\s+not\s+carried|no\s+longer\s+carried|"
    r"ruled\s+out|reworded|rewords|overridden|reversed|answered|overtaken|overtakes)\b",
    re.I)
# Words that state the ending without naming the ruling (the convention's last clause, widened to the forms the
# repository uses): "... is history", "kept as history", "no longer part of the theory", "stays as mathematics".
ENDED_ANYWAY = re.compile(
    r"\b(?:is|are|was|were|stays?|remains?|kept\s+as|marked\s+as|now)\s+history\b|\b(?:is|are)\s+historical\b|\bhistory,\s+not\s+(?:theory|current)\b|"
    r"\bno\s+longer\s+part\s+of\s+the\s+(?:theory|model)\b|\b(?:stays?|kept|remains?)\s+(?:in\s+Lean\s+)?as\s+mathematics\b|"
    r"\bno\s+longer\s+(?:a\s+)?(?:candidates?|part\s+of)\b|\b(?:is|are|was|were)\s+(?:archived|withdrawn)\b|"
    r"\bencod\w*\s+of\s+an\s+older\s+picture\b|\bnot\s+part\s+of\s+the\s+(?:theory|model)\b|"
    r"\b(?:this|the|that)\s+(?:row|line|sentence|entry|passage|note|clause)\s+(?:read|said|stated|used\s+to\s+say)\b",
    re.I)
NEGATION = re.compile(r"\b(?:not|never|no|nor|neither|without|cannot|nothing|none|rather\s+than|instead\s+of|in\s+place\s+of)\b|n't\b", re.I)
KEY = re.compile(r"\b(?:W-\d{3}|TC-\d{3})\b")
ISO = re.compile(r"\b(20\d\d)-(\d\d)-(\d\d)\b")
PATH_DATE = re.compile(r"(20\d\d)-?(\d\d)-?(\d\d)")
AS_OF = re.compile(r"^\s*As of (20\d\d-\d\d-\d\d)\b", re.M)
LINK = re.compile(r"\]\(\s*<?([^)\s>]+)>?(?:\s+\"[^\"]*\")?\s*\)")
TICKED = re.compile(r"`([^`\s]+\.(?:md|json|jsonl))(?:#[^`\s]*)?`")
BARE = re.compile(r"(?<![\w/.`(\[-])((?:\.\.?/)*(?:[\w.-]+/)+[\w.-]+\.(?:md|json|jsonl))\b")
BEFORE_CURRENT = re.compile(
    r"\bcurrent\b(?:\s+[\w'-]+){0,4}\s*(?:is|are|lives|sits|stands|now|:|=|in|at|see|under)?\s*(?:the\s+|in\s+|at\s+)?"
    r"[`\[(<\"“]*\s*$", re.I)
AFTER_CURRENT = re.compile(r"^[`\])>\"”]*(?:\s+[\w'(),-]+){0,3}?\s+(?:is|as|remains|stays|being)\s+(?:the\s+)?current\b",
                           re.I)


class Finding:
    def __init__(self, kind, where, message, fix, picture=None, match=None, sentence=None):
        self.kind, self.where, self.message, self.fix = kind, where, message, fix
        self.picture, self.match, self.sentence = picture, match, sentence

    def __str__(self):
        return f"BASELINE {self.kind}: {self.where}: {self.message}\n    Fix: {self.fix}"


def norm(text):
    text = text.replace("“", '"').replace("”", '"').replace("‘", "'").replace("’", "'")
    return re.sub(r"\s+", " ", text).strip().lower()


def iso(value):
    m = ISO.search(value or "")
    if not m:
        return None
    try:
        return date(int(m.group(1)), int(m.group(2)), int(m.group(3)))
    except ValueError:
        return None


def strings(value):
    if isinstance(value, str):
        yield value
    elif isinstance(value, dict):
        for v in value.values():
            yield from strings(v)
    elif isinstance(value, list):
        for v in value:
            yield from strings(v)


# ---------------------------------------------------------------------------------------------------------------- data

def load_approvals(root, cfg):
    rows = {}
    path = root / cfg["approvals"]
    for line in path.read_text(encoding="utf-8").splitlines():
        if line.strip():
            row = json.loads(line)
            rows.setdefault(row["key"], []).append(row)
    dated = [d for d in (iso(r.get("date")) for rs in rows.values() for r in rs) if d]
    return rows, (max(dated) if dated else None)


def change_record(root, key):
    folder = root / "theory/changes"
    hits = sorted(folder.glob(f"{key}-*.md")) if folder.is_dir() else []
    return hits[0] if hits else None


def load_pictures(root, cfg, rows, pictures_path=None):
    """Return (pictures, findings). A picture whose ruling does not verify is reported, and still scanned. The list is
    the root's own file unless pictures_path names another (to check a tree that does not have the file yet)."""
    findings = []
    path = Path(pictures_path) if pictures_path else root / cfg["pictures"]
    where = str(pictures_path) if pictures_path else cfg["pictures"]
    if not path.is_file():
        return [], [Finding("PICTURES", where, "the list of ended pictures is missing",
                            f"restore {where} (tracker #229)")]
    try:
        doc = json.loads(path.read_text(encoding="utf-8"))
    except json.JSONDecodeError as error:
        return [], [Finding("PICTURES", where, f"not valid JSON ({error})", f"repair {where}")]
    approved = norm((root / cfg["approved_text"]).read_text(encoding="utf-8"))
    pictures, seen = [], set()
    for pic in doc.get("pictures", []):
        pid = pic.get("id", "?")
        label = f"{where} [{pid}]"
        if pid in seen:
            findings.append(Finding("PICTURES", label, "duplicate id", "give each picture its own id"))
        seen.add(pid)
        for field in ("id", "name", "rulings", "replaced_by", "patterns"):
            if not pic.get(field):
                findings.append(Finding("PICTURES", label, f"field '{field}' is missing or empty",
                                        f"add '{field}' to the entry"))
        for ruling in pic.get("rulings", []):
            key, quote = ruling.get("key", ""), ruling.get("quote", "")
            if key.startswith("TC-"):
                record = change_record(root, key)
                if record is None:
                    findings.append(Finding("PICTURES", label, f"change record {key} not found under theory/changes/",
                                            "name an existing change record or an approval key"))
                elif norm(quote) not in norm(record.read_text(encoding="utf-8")):
                    findings.append(Finding("PICTURES", label, f"quote {quote!r} is not in {record.relative_to(root)}",
                                            "copy the quote exactly from the change record"))
            elif key not in rows:
                findings.append(Finding("PICTURES", label, f"ruling key {key} is not in {cfg['approvals']}",
                                        "name a key that exists in the approvals file"))
            elif not any(norm(quote) in norm(s) for r in rows[key] for s in strings(r)):
                findings.append(Finding("PICTURES", label, f"quote {quote!r} is not in any field of {key}",
                                        f"copy the quote exactly from {key} in {cfg['approvals']}"))
        if pic.get("replaced_by") and norm(pic["replaced_by"]) not in approved:
            findings.append(Finding("PICTURES", label, f"the replacement sentence is not in {cfg['approved_text']}: "
                                    f"{pic['replaced_by']!r}",
                                    "quote a sentence that the approved text states now (it may have been reworded "
                                    "by a change record)"))
        compiled = []
        for entry in pic.get("patterns", []):
            source = entry if isinstance(entry, str) else entry.get("re", "")
            guard = pic.get("negation_guard", True) if isinstance(entry, str) else entry.get(
                "negation_guard", pic.get("negation_guard", True))
            try:
                compiled.append((re.compile(source, re.I), guard, source))
            except re.error as error:
                findings.append(Finding("PICTURES", label, f"pattern does not compile ({error}): {source}",
                                        "correct the regular expression"))
        quotes = [norm(r.get("quote", "")) for r in pic.get("rulings", []) if r.get("quote")]
        keys = [r.get("key", "") for r in pic.get("rulings", []) if r.get("key")]
        pictures.append(dict(pic, compiled=compiled, quotes=quotes, keys=keys))
    return pictures, findings


# ---------------------------------------------------------------------------------------------------------- structure

def page_is_history(rel, text):
    if "history" in Path(rel).parts[:-1]:
        return True
    lines = [line for line in text.splitlines() if line.strip()]
    for i, line in enumerate(lines[:6]):
        if line.lstrip().startswith(PAGE_MARKER):
            return True
        if i == 0 and not line.startswith("#") and not line.startswith("<!--"):
            break
    return False


def cut(lines, until):
    """Lines (number, text) of the zone; None if the 'until' marker is missing."""
    numbered = list(enumerate(lines, 1))
    if not until:
        return numbered
    for i, (_, text) in enumerate(numbered):
        if until in text:
            return numbered[:i]
    return None


def unquote(line):
    """A line without its Markdown blockquote prefix."""
    return re.sub(r"^\s*(?:>\s?)+", "", line)


def paragraphs(numbered):
    """Split numbered lines into paragraphs: dicts with 'lines' [(no, text)] and 'exempt' (reason or None)."""
    out, current, fence, stack = [], None, None, []  # stack: (level, reason)

    def close():
        nonlocal current
        if current and current["lines"]:
            out.append(current)
        current = None

    def section_reason():
        return stack[-1][1] if stack else None

    for no, text in numbered:
        f = FENCE.match(text)
        if fence is None:
            h = HEADING.match(text)
            if h:
                close()
                level, title = len(h.group(1)), h.group(2)
                while stack and stack[-1][0] >= level:
                    stack.pop()
                reason = None
                if title.strip().rstrip(":").strip() == SUPERSEDED_HEADING or title.startswith(SUPERSEDED_HEADING):
                    reason = "superseded-pictures section"
                elif HISTORY_HEADING.match(title):
                    reason = f"history section ({title.strip()[:60]})"
                inherited = section_reason()
                stack.append((level, reason or inherited))
                continue
            if f:
                close()
                fence = f.group(1)[:3]
                current = {"lines": [], "fenced": True}
                continue
            if not text.strip() or re.fullmatch(r"\s*>\s*", text):
                close()
                continue
            if ITEM.match(unquote(text)) and current is not None:
                close()
            if current is None:
                current = {"lines": []}
            current["lines"].append((no, text))
        else:
            if f and f.group(1).startswith(fence):
                fence = None
                close()
                continue
            if not text.strip():
                close()
                current = {"lines": [], "fenced": True}
                continue
            if current is None:
                current = {"lines": [], "fenced": True}
            current["lines"].append((no, text))
        if current is not None:
            current.setdefault("section", section_reason())
    close()
    for par in out:
        joined = "\n".join(t for _, t in par["lines"])
        par["exempt"] = par.get("section") or ("paragraph history marker" if PARAGRAPH_MARKER.search(joined) else None)
    return out


def sentences(text, clauses=True):
    """(start, end) offsets of the clauses a statement is judged in: split after . ! ? followed by space, and at ;
    outside parentheses. Never split inside a quotation, except at its own last full stop ("... the model." *Note*)."""
    cuts, depth, quote, curly = [0], 0, False, 0
    n = len(text)
    for i, ch in enumerate(text):
        if ch == '"':
            quote = not quote
        elif ch == "“":
            curly += 1
        elif ch == "”":
            curly = max(0, curly - 1)
        inside = quote or curly > 0
        if not inside:
            if ch == "(":
                depth += 1
            elif ch == ")":
                depth = max(0, depth - 1)
        if ch in ".!?" or (clauses and ch == ";" and depth == 0 and not inside):
            j = i + 1
            closing = j < n and text[j] in '"”'
            while j < n and text[j] in '"”\')]*_':
                j += 1
            if j < n and text[j].isspace() and (not inside or closing) and (ch == ";" or depth == 0 or closing):
                if ch != ";" or not inside:
                    cuts.append(j)
                    if closing:
                        quote, curly = False, 0
    cuts.append(n)
    return [(a, b) for a, b in zip(cuts, cuts[1:]) if text[a:b].strip()]


def prose(text):
    """Text without the paths it names: a word of ending inside `theory/history/x.md` states nothing."""
    for regex in (LINK, TICKED, BARE):
        text = regex.sub(" ", text)
    return text


def states_ending(clause, sentence, pic):
    """The clause (or the whole sentence it is in) states the ending: the sentence quotes the ruling or names its key
    with a word of ending, or the clause itself says the thing is history."""
    flat = norm(sentence)
    sentence, clause = prose(sentence), prose(clause)
    if any(q and q in flat for q in pic["quotes"]):
        return "sentence quotes the ruling"
    for key in pic["keys"]:
        if re.search(rf"\b{re.escape(key)}\b", sentence) and ENDING.search(sentence):
            return f"sentence names {key} with a word of ending"
    if ENDED_ANYWAY.search(clause):
        return "sentence says it is history"
    return None


def negated(text, start, end):
    """A negation in the clause before the match, or inside the match ("L2 is never computed from")."""
    clause = text[max(0, start - 60):start]
    clause = re.split(r"[.;:!?]", clause)[-1]
    return bool(NEGATION.search(clause) or NEGATION.search(text[start:end]))


def scan_text(paras, pictures, where, report=None):
    findings = []
    for par in paras:
        text = "\n".join(unquote(t) for _, t in par["lines"])
        offsets, pos = [], 0
        for no, t in par["lines"]:
            offsets.append((pos, no))
            pos += len(unquote(t)) + 1

        def line_of(offset):
            no = par["lines"][0][0]
            for start, n in offsets:
                if start <= offset:
                    no = n
            return no

        flat = text.replace("\n", " ")
        # A link's target is an address, not a statement: "[TC-032](changes/TC-032-archive-tent-...md)" says nothing
        # about a tent. Blank it out, keeping every offset.
        flat = re.sub(r"(?<=\])\([^)\s]*\)", lambda m: " " * len(m.group(0)), flat)
        bounds = sentences(flat)
        whole = sentences(flat, clauses=False)
        for pic in pictures:
            for regex, guard, source in pic["compiled"]:
                for m in regex.finditer(flat):
                    if guard and negated(flat, m.start(), m.end()):
                        continue
                    if par["exempt"]:
                        if report is not None:
                            report.append(f"{where(line_of(m.start()))}: {pic['id']} exempt ({par['exempt']})")
                        continue
                    a, b = next(((a, b) for a, b in bounds if a <= m.start() < b), (0, len(flat)))
                    sa, sb = next(((x, y) for x, y in whole if x <= m.start() < y), (a, b))
                    reason = states_ending(flat[a:b], flat[sa:sb], pic)
                    if reason:
                        if report is not None:
                            report.append(f"{where(line_of(m.start()))}: {pic['id']} exempt ({reason})")
                        continue
                    key = pic["rulings"][0]
                    findings.append(Finding(
                        "ENDED PICTURE", where(line_of(m.start())),
                        f"{pic['name']} (ended by {key['key']}: \"{key['quote']}\"): \"{m.group(0)}\" in "
                        f"\"{flat[a:b].strip()[:220]}\"",
                        f"reword it to the current statement (theory/CURRENT-POSITION.md: \"{pic['replaced_by']}\"), "
                        f"or, if it is kept as history, mark it as {CONVENTION} says: a \"(History:\" or leading "
                        f"\"*History:*\" marker in the paragraph, a section headed \"... (history)\", or name the "
                        f"ruling in the same sentence ({key['key']}, quoted or with \"withdrawn\"/\"replaced\"/"
                        f"\"history\").", picture=pic["id"], match=m.group(0), sentence=flat[a:b].strip()))
                    break  # one finding per pattern per paragraph is enough to locate it
    return findings


def json_paragraphs(raw, fields):
    doc = json.loads(raw)
    lines = raw.splitlines()
    out = []

    def line_for(value):
        probe = json.dumps(value, ensure_ascii=False)[1:41]
        for i, line in enumerate(lines, 1):
            if probe and probe in line:
                return i
        return 0

    def walk(node, path):
        if isinstance(node, dict):
            for k, v in node.items():
                if isinstance(v, str) and any(fnmatch.fnmatch(k, f) for f in fields):
                    no = line_for(v)
                    par = {"lines": [(no, v)], "path": path + [k]}
                    par["exempt"] = "paragraph history marker" if PARAGRAPH_MARKER.search(v) else None
                    out.append(par)
                else:
                    walk(v, path + [k])
        elif isinstance(node, list):
            for i, v in enumerate(node):
                walk(v, path + [str(i)])

    walk(doc, [])
    return out


# --------------------------------------------------------------------------------------------------------------- zones

def zone_files(root, zone):
    pattern = zone["path"]
    if zone.get("glob"):
        hits = sorted(p for p in root.glob(pattern) if p.is_file() and not ({"node_modules", ".venv"} & set(p.parts)))
        return [p.relative_to(root).as_posix() for p in hits], not hits
    return [pattern], False


def check_zones(root, cfg, pictures, report=None):
    findings, seen = [], set()
    for zone in cfg["current_zones"]:
        files, empty = zone_files(root, zone)
        if empty and zone.get("optional"):
            continue
        if empty:
            findings.append(Finding("CONFIG", zone["path"], "the zone matches no file",
                                    "restore the zone's files or correct the zone in the configuration"))
            continue
        for rel in files:
            if rel in seen:
                continue
            seen.add(rel)
            path = root / rel
            if not path.is_file():
                if zone.get("optional"):
                    continue
                findings.append(Finding("ZONE MISSING", rel, "a current zone file is missing",
                                        "restore the file, or remove it from current_zones in "
                                        ".github/scripts/baseline_zones.json if it was retired on purpose"))
                continue
            raw = path.read_text(encoding="utf-8")
            if page_is_history(rel, raw):
                if report is not None:
                    report.append(f"{rel}: whole page is history by the convention; not scanned")
                continue
            if zone.get("json_prose"):
                paras = json_paragraphs(raw, zone["json_prose"])
                by_line = {}
                for par in paras:
                    by_line[par["lines"][0][0]] = ".".join(par["path"])
                findings += scan_text(paras, pictures,
                                      lambda no, rel=rel, by_line=by_line: f"{rel}:{no} ({by_line.get(no, '?')})",
                                      report)
                continue
            numbered = cut(raw.splitlines(), zone.get("until"))
            if numbered is None:
                findings.append(Finding("ZONE MISSING", rel, f"the line {zone['until']!r} that ends the current zone "
                                        "is missing, so the zone cannot be read",
                                        f"add the line {zone['until']!r} above the earlier notices (tracker #228)"))
                continue
            findings += scan_text(paragraphs(numbered), pictures, lambda no, rel=rel: f"{rel}:{no}", report)
    return findings


# --------------------------------------------------------------------------------------------------------- entry pages

def refs(text):
    out = []
    for regex in (LINK, TICKED, BARE):
        for m in regex.finditer(text):
            target = m.group(1).split("#")[0]
            if not target or "://" in target or target.startswith(("mailto:", "/")):
                continue
            start = m.start()
            if regex is LINK:  # the link's text belongs to the reference: "The current map is [here](x.md)"
                opening = text.rfind("[", 0, start)
                start = opening if opening >= 0 else start
            out.append((start, m.end(), target))
    return out


def resolve(root, page_rel, target):
    base = (root / page_rel).parent
    for candidate in (base / target, root / target):
        resolved = Path(os.path.normpath(candidate))
        try:
            rel = resolved.relative_to(root).as_posix()
        except ValueError:
            continue
        if resolved.exists():
            return rel
    try:
        return Path(os.path.normpath(base / target)).relative_to(root).as_posix()
    except ValueError:
        return target


def page_date(root, rel):
    """The date a page gives itself: its "As of" line, else a date in its path (a dated folder or file). A page that
    states no date is not dated here: when it was last edited says nothing about whether a ruling overtook it."""
    path = root / rel
    if path.is_file():
        head = "\n".join(path.read_text(encoding="utf-8", errors="replace").splitlines()[:15])
        m = AS_OF.search(head)
        if m:
            return iso(m.group(1)), "its \"As of\" line"
    m = PATH_DATE.search(rel)
    if m:
        try:
            return date(int(m.group(1)), int(m.group(2)), int(m.group(3))), "the date in its path"
        except ValueError:
            pass
    return None, None


def check_entry_pages(root, cfg, newest):
    findings = []
    designated = set(cfg.get("current_pages", []))
    for entry in cfg["entry_pages"]:
        files, empty = zone_files(root, entry)
        if empty:
            findings.append(Finding("CONFIG", entry["path"], "the entry-page pattern matches no file",
                                    "restore the files or correct entry_pages"))
            continue
        for rel in files:
            path = root / rel
            if not path.is_file():
                findings.append(Finding("ZONE MISSING", rel, "an entry page is missing",
                                        "restore it, or remove it from entry_pages if it was retired on purpose"))
                continue
            numbered = cut(path.read_text(encoding="utf-8").splitlines(), entry.get("until"))
            if numbered is None:
                findings.append(Finding("ZONE MISSING", rel, f"the line {entry['until']!r} that ends the entry "
                                        "part is missing",
                                        f"add the line {entry['until']!r} above the earlier notices (tracker #228)"))
                continue
            text = "\n".join(t for _, t in numbered)
            pointed = {resolve(root, rel, t) for _, _, t in refs(text)}
            for need in cfg["required_pointers"]:
                if need not in pointed:
                    findings.append(Finding("ENTRY POINTER", rel, f"does not point to {need}",
                                            f"add a link to {need} near the top of the page (what the model is now "
                                            f"is there)"))
            for par in paragraphs(numbered):
                if par["exempt"]:
                    continue
                flat = " ".join(unquote(t) for _, t in par["lines"])
                bounds = sentences(flat, clauses=False)
                for index, (a, b) in enumerate(bounds):
                    sentence = flat[a:b]
                    # The ending may be stated in the pointer's own sentence or in the one right after it ("... the
                    # current state is X. *Overtaken 2026-11-14: ...*"); a word of ending elsewhere in a long
                    # paragraph does not excuse a bare pointer.
                    following = flat[bounds[index + 1][0]:bounds[index + 1][1]] if index + 1 < len(bounds) else ""
                    if any(ENDING.search(prose(t)) or ENDED_ANYWAY.search(prose(t)) for t in (sentence, following)):
                        continue
                    for start, end, target in refs(sentence):
                        if not (BEFORE_CURRENT.search(sentence[:start]) or AFTER_CURRENT.search(sentence[end:])):
                            continue
                        target_rel = resolve(root, rel, target)
                        if target_rel in designated:
                            continue
                        no = numbered[0][0]
                        for n, t in par["lines"]:
                            if target in t:
                                no = n
                                break
                        target_path = root / target_rel
                        history = "history" in Path(target_rel).parts[:-1] or (
                            target_path.is_file() and page_is_history(
                                target_rel, target_path.read_text(encoding="utf-8", errors="replace")))
                        if history:
                            findings.append(Finding(
                                "ENTRY CURRENT", f"{rel}:{no}", f"calls {target_rel} current, but it is history by the "
                                f"convention: \"{sentence.strip()[:200]}\"",
                                "point to theory/current.md and theory/CURRENT-POSITION.md as the current statement, "
                                f"and name {target_rel} as history if it is kept"))
                            continue
                        when, source = page_date(root, target_rel)
                        if newest and when and when < newest:
                            findings.append(Finding(
                                "ENTRY CURRENT", f"{rel}:{no}", f"calls {target_rel} current, but its date "
                                f"({when.isoformat()}, from {source}) is older than the newest approval "
                                f"({newest.isoformat()}): \"{sentence.strip()[:200]}\"",
                                "point to theory/current.md and theory/CURRENT-POSITION.md as the current statement, "
                                f"and call {target_rel} a dated record (\"as it stood on {when.isoformat()}\") or "
                                f"mark it history ({CONVENTION})"))
    return findings


def check_fronts(root, cfg, newest):
    findings = []
    for front in cfg.get("dated_fronts", []):
        rel = front["path"]
        path = root / rel
        if not path.is_file():
            findings.append(Finding("FRONT DATE", rel, "the page is missing", "restore it"))
            continue
        lines = path.read_text(encoding="utf-8").splitlines()
        if front["date_from"] == "as_of":
            m = AS_OF.search("\n".join(lines))
            when = iso(m.group(1)) if m else None
            what = "its \"As of\" date"
        else:
            numbered = cut(lines, front.get("until"))
            if numbered is None:
                continue  # reported as ZONE MISSING by the entry-page rule
            head = [t for _, t in numbered if t.strip()][:5]
            when = next((iso(t) for t in head if iso(t)), None)
            what = "the date of its top section"
        if when is None:
            findings.append(Finding("FRONT DATE", rel, f"{what} cannot be found",
                                    "state the date the page was brought up to date"
                                    + (" (\"As of YYYY-MM-DD.\")" if front["date_from"] == "as_of" else
                                       " in the first line of its top section")))
        elif newest and when < newest:
            fix = ("regenerate it: update research/operating-state.json and run `python3 tools/operating_state.py "
                   "render`" if rel == "CURRENT.md" else "bring the top section up to the newest approval and date it")
            findings.append(Finding("FRONT DATE", rel, f"{what} ({when.isoformat()}) is older than the newest dated "
                                    f"approval ({newest.isoformat()}) in {cfg['approvals']}", fix))
    return findings


def check_superseded_section(root, cfg, pictures, notes):
    spec = cfg.get("superseded_section")
    if not spec:
        return []
    rel = spec["path"]
    path = root / rel
    if not path.is_file():
        notes.append(f"BASELINE SKIP: {rel} is missing; the superseded-pictures section is not checked")
        return []
    lines = path.read_text(encoding="utf-8").splitlines()
    start, level = None, None
    for i, line in enumerate(lines):
        h = HEADING.match(line)
        if h and h.group(2).strip().startswith(spec["heading"]):
            start, level = i, len(h.group(1))
            break
    if start is None:
        notes.append(f"BASELINE SKIP: {rel} has no section \"{spec['heading']}\" yet (tracker #228 adds it); the "
                     "pairing with theory/superseded-pictures.json is not checked")
        return []
    end = len(lines)
    for j in range(start + 1, len(lines)):
        h = HEADING.match(lines[j])
        if h and len(h.group(1)) <= level:
            end = j
            break
    body = list(enumerate(lines[start + 1:end], start + 2))
    text = "\n".join(t for _, t in body)
    findings = []
    known = {k for pic in pictures for k in pic["keys"]}
    cited = set(KEY.findall(text))
    for pic in pictures:
        if pic["keys"] and pic["keys"][0] not in cited:
            findings.append(Finding("SUPERSEDED SECTION", f"{rel}:{start + 1}",
                                    f"the picture \"{pic['name']}\" ({pic['keys'][0]}) is not named by its ruling key",
                                    f"add an item naming it and {pic['keys'][0]}, or remove the picture from "
                                    f"{cfg['pictures']} if it is not ended"))
    for no, t in body:
        if not ITEM.match(t) or re.match(r"^\s*\|[\s:|-]*\|?\s*$", t):
            continue
        if re.match(r"^\s*\|", t) and not KEY.search(t) and no == body[0][0]:
            continue
        keys = set(KEY.findall(t))
        if not keys & known:
            findings.append(Finding("SUPERSEDED SECTION", f"{rel}:{no}",
                                    "an item names no ruling of a picture in the list: \"" + t.strip()[:160] + "\"",
                                    f"add the picture to {cfg['pictures']} (with its ruling, its replacement and its "
                                    "patterns), or name the ruling key that ended it"))
    return findings


def check_companions(root, cfg, notes):
    findings = []
    for rel in cfg.get("companions", []):
        path = root / rel
        if not path.is_file():
            notes.append(f"BASELINE SKIP: {rel} is not present yet; not checked")
            continue
        try:
            json.loads(path.read_text(encoding="utf-8"))
        except (json.JSONDecodeError, UnicodeDecodeError) as error:
            findings.append(Finding("COMPANION", rel, f"does not parse as JSON ({error})", f"repair {rel}"))
    return findings


# ---------------------------------------------------------------------------------------------------------------- main

def load_claims(root, cfg):
    path = root / cfg.get("claims", "theory/CLAIMS.jsonl")
    rows = {}
    if path.is_file():
        for line in path.read_text(encoding="utf-8").splitlines():
            if line.strip():
                row = json.loads(line)
                rows[row.get("id")] = row
    return rows


def ws(text):
    return re.sub(r"\s+", " ", text).strip()


def locate(lines, statement):
    """(first, last) line numbers of the block of lines whose words, whitespace aside, are exactly the statement."""
    target = ws(statement)
    for i, line in enumerate(lines):
        head = ws(line)
        if not head or not target.startswith(head):
            continue
        acc = []
        for j in range(i, len(lines)):
            acc.append(lines[j])
            joined = ws(" ".join(acc))
            if joined == target:
                return i + 1, j + 1
            if not target.startswith(joined):
                break
    return None


def apply_allowances(root, cfg, findings, rows, pictures, report=None):
    """Excuse the findings that lie inside an approved claims-list row named in bound_approved_rows, when every condition
    holds; report each condition that fails, and every entry that excuses nothing (records/HISTORY-CONVENTION.md)."""
    entries = cfg.get("bound_approved_rows", [])
    if not entries:
        return findings
    claims = load_claims(root, cfg)
    keys_of = {pic["id"]: pic["keys"] for pic in pictures}
    excused, extra = set(), []
    for entry in entries:
        rel, rid, key = entry.get("file", ""), entry.get("row", ""), entry.get("ruling", "")
        label = f"{rel} (bound_approved_rows: {rid}, {key})"

        def fail(condition, fix):
            extra.append(Finding("ALLOWANCE", label, f"the allowance does not apply: {condition}", fix))

        row = claims.get(rid)
        if row is None:
            fail(f"{rid} is not in the claims list", "name a row of theory/CLAIMS.jsonl, or remove the entry")
            continue
        if row.get("status") != "approved":
            fail(f"{rid} has status {row.get('status')!r}, not approved",
                 "remove the entry; a line no approved row binds is reworded or moved to history")
            continue
        if key not in rows:
            fail(f"{key} is not in {cfg['approvals']}", "name the ruling that ended part of the row")
            continue
        path = root / rel
        if not path.is_file():
            fail(f"{rel} does not exist", "name the file that carries the row")
            continue
        lines = path.read_text(encoding="utf-8").splitlines()
        span = locate(lines, row.get("statement", ""))
        if span is None:
            fail(f"{rid}'s statement, as the register holds it, is not found word for word in {rel}",
                 "restore the row's words, or run `make pins` if the register is stale")
            continue
        first, last = span
        inside = [f for f in findings if f.kind == "ENDED PICTURE" and finding_file(f) == rel
                  and first <= int(f.where.split(":")[1].split(" ")[0]) <= last]
        wrong = [f for f in inside if key not in keys_of.get(f.picture, [])]
        for f in wrong:
            fail(f"{key} is not a ruling of the picture reported at {f.where} ({f.picture})",
                 "the allowance excuses only the picture its ruling ended")
        inside = [f for f in inside if f not in wrong and ws(f.match) in ws(row.get("statement", ""))]
        end = len(lines)
        for j in range(last, len(lines)):
            if HEADING.match(lines[j]):
                end = j
                break
        if not any(re.search(rf"\b{re.escape(key)}\b", t) for t in lines[last:end]):
            fail(f"no sentence naming {key} stands after line {last} in the same section of {rel} (the reading "
                 "beside the row)", f"add the reading sentence, naming {key}, directly after the row")
            continue
        if not inside:
            if not wrong:
                fail("it excuses nothing", "remove the entry: nothing in the row is reported any more")
            continue
        for f in inside:
            excused.add(id(f))
            if report is not None:
                report.append(f"{f.where}: {f.picture} excused by bound_approved_rows ({rid}, {key}): {entry.get('reason', '')}")
    return [f for f in findings if id(f) not in excused] + extra


def finding_file(finding):
    return finding.where.split(":", 1)[0].split(" ", 1)[0]


def run(root, config=DEFAULT_CONFIG, report=False, pictures=None, only=None):
    """Return (findings, notes, report_lines). config and pictures may be absolute paths outside root; only, a list of
    root-relative paths, keeps the findings on those files (and any PICTURES or CONFIG finding, which concerns all)."""
    root = Path(root)
    cfg = json.loads((root / config).read_text(encoding="utf-8"))
    rows, newest = load_approvals(root, cfg)
    pictures_list, findings = load_pictures(root, cfg, rows, pictures)
    pictures = pictures_list
    notes, lines = [], ([] if report else None)
    if newest is None:
        findings.append(Finding("CONFIG", cfg["approvals"], "no dated row found", "check the approvals file"))
    findings += apply_allowances(root, cfg, check_zones(root, cfg, pictures, lines), rows, pictures, lines)
    findings += check_entry_pages(root, cfg, newest)
    findings += check_fronts(root, cfg, newest)
    findings += check_superseded_section(root, cfg, pictures, notes)
    findings += check_companions(root, cfg, notes)
    if only:
        keep = {Path(os.path.normpath(o)).as_posix() for o in only}
        findings = [f for f in findings if f.kind in ("PICTURES", "CONFIG", "ALLOWANCE") or finding_file(f) in keep]
        if lines:
            lines = [l for l in lines if l.split(":", 1)[0] in keep]
    return findings, notes, (lines or [])


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--root", type=Path, default=ROOT)
    parser.add_argument("--config", type=Path, default=DEFAULT_CONFIG)
    parser.add_argument("--pictures", type=Path, default=None,
                        help="the list of ended pictures (default: theory/superseded-pictures.json in --root)")
    parser.add_argument("--only", nargs="+", metavar="PATH", default=None,
                        help="report only findings on these files (paths relative to --root)")
    parser.add_argument("--report", action="store_true", help="also list every exemption that applied")
    args = parser.parse_args(argv)
    findings, notes, lines = run(args.root, args.config, args.report, args.pictures, args.only)
    for line in lines:
        print("exempt:", line)
    for note in notes:
        print(note)
    for finding in findings:
        print(finding)
    kinds = {}
    for finding in findings:
        kinds[finding.kind] = kinds.get(finding.kind, 0) + 1
    summary = ", ".join(f"{k} {v}" for k, v in sorted(kinds.items())) or "none"
    print(f"check_baseline: {len(findings)} failure(s) ({summary}); {len(notes)} skipped rule(s)")
    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main())
