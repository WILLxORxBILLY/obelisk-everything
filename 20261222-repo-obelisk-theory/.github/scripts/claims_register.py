"""Build and check the Obelisk claims register (theory/CLAIMS.jsonl).

The register is an index, not theory text. Each row names one claim, its
current statement copied verbatim from an approval carrier, the Will approval
that governs it (K1: the latest approval governs each claim), the earlier
approvals it supersedes, and the files that state or use it.

Inputs (all tracked in the repository):
- theory/CURRENT-POSITION.md               approval carrier (S-keyed sections)
- theory/formalization/RULES.md            approval carrier (S52 encoding; its section E, the interior, left for
                                           theory/history/ under TC-046, tracker #224, and its rows are retired)
- theory/current-source/SOURCE-MAP.json    source identities and the interior adoption
- theory/APPROVALS.jsonl            verbatim Will approvals, snapshot of the private record
- theory/claims-bindings.json       Hermes bindings: section approvals, claim-map ids, extras
- THEORY-TEXT-COMPARISON.md         CP line to THEORY.md line matches (locations only)
- theory/proofs/claim-map.json      proof claim ids
- record folders inside this repository: theory/conjectures/ (C-) and theory/changes/ (TC-).
  The canonicle layout also read hypotheses (H-), lessons (L-), instruments (I-) and experiment
  runs (E-) from its sibling ../experiments/ home; that home is not part of this repository, so
  those folders are no longer listed (tracker #41, 2026-10-27). No H-, L-, I- or E- record file exists
  here; a C- or TC- header that links to one fails as an unresolved link. The register itself still
  holds 17 rows, H-001 to H-017, whose source paths are canonicle's ../experiments/register/hypotheses/.
  They are kept as pointers on Will's pasted answer of 2026-11-13 (W-102, TC-042; tracker #48;
  archive/records/runs/20261027-checker-scope/RESULTS.md). tracker #211 (P3): a rebuild now keeps those 17 rows exactly
  as recorded, neither retired nor changed, so it decides nothing about them. (Reworded 2026-11-13, agent-written,
  tracker #212, review finding 8.)

tracker #211 (P3): a rebuild reproduces the register. CURRENT-POSITION paragraphs are registered one tagged
segment at a time, each under its own ruling tag (split_at_tags); a line holding a live row's approved words
with a dated amendment inserted binds to that row (bind_amendment); and what the register recorded that the
text no longer shows is carried forward from the register's row with the same id (carry_forward, assign_ids).
records/runs/20261113-register-sync/RESULTS.md gives each rule and the row changes it made.

tracker #214: nothing refers to a carrier by line number. theory/claims-bindings.json quotes the words it binds (a
claim-map anchor {path, section, text}, a succession's to_text, a THEORY.md text); a binding that names a line is an
error, and one whose words are gone is an error that names it. The register's carrier lines are derived positions:
when text is added above them the register is stale, and `make pins` (this script's build) rewrites them. A recorded
line is carried to the current text through the lines whose text is unchanged (LineMap), so an amended line still
binds to its row and a refused line still stops the build after lines move. Record files are read from what git
tracks (staged files count), so an untracked draft is never read. records/runs/20261113-stable-refs/RESULTS.md.

tracker #214, after review (records/runs/20261113-stable-refs/review.md): what the removed pins guarded is now checked
against git. Plain `check` and `build` compare the register with the registers committed at the merge-base of HEAD
with main, at HEAD and, during a merge, at MERGE_HEAD (history_errors: no id disappears; a CL- id and a retired row
keep their statements, except a revision that names what it replaced; a retired row stays retired and keeps every
field; fields written by hand are only added to; revised_from and carrier_note stay; no row is retired that was never
live in a committed register), and `build` refuses to write a register that breaks those rules, or one that would
after its rebuild; plain `check` says which. `build` writes the refused lines, by their words, to
theory/CLAIMS-refused.jsonl; `check` and `check --statements` fail on a refused entry that is not in that file at the
base, until a person tags or binds the sentence. A quoted binding binds only the block it starts. The recheck's
findings R2-1 to R2-6 (review.md, "Recheck of 55fe112b..e315ce44") are applied (2026-11-13).

tracker #219 (Will, 2026-11-14, ledger dec-20261114-b7231f99-msg-8643: "Yes, add that"): one declared path past that
guard and no other. A refused entry new since the base is accepted only when a declaration added since the base in
refused_rewordings (theory/claims-bindings.json: carrier, from_text, from_sha256, to_text, to_sha256, approval, tc,
reason) pins it and the entry it replaces by the sha256 of their complete collapsed words; the old entry was known at
the base, is gone now and sat in the same section of the same carrier; the approval's row cites the change record; the
approval is a new one (absent from theory/APPROVALS.jsonl at the base) and the change record a file added since the
base, which names the approval and quotes the new words around every change with three unchanged words on each side;
every W- and TC- key the new entry carries resolves and was the old entry's, the declaration's, or the change record's;
and the new entry brings no new kind of refusal reason (settle_rewordings, conditions (a) to (k), after review-219-GR
and its recheck review-219-GR2). A declaration already at the base is only ever spent.

tracker #219, review-219-GR2 finding 4, superseded by the paragraph after next (Will's principle: words in the approved documents change only under a NEW
approval of his, recorded with a NEW change record): plain `check` and `build` fail on an approved row that is not in
the register at the base unless its approval is a key absent from theory/APPROVALS.jsonl at the base whose row cites a
change record added since the base that covers the row's words (unlicensed_approved_rows; the exact rule is above it). An invalid declaration is an error naming
the condition, and `build` then writes nothing. `build` records on each accepted entry what it was reworded from and
the approval and change record (reworded_from, reworded_approval, reworded_tc); once that is on main the entry is known
and the declaration is spent.

tracker #219 after review-219-GR3, and tracker #224 (agent-written by ratchet, 2026-11-14): claims are judged by what
they are, not by register id. A claim is an approved row's collapsed statement with its approval key (and its id, for a
claim-map or record row). (A) every approved claim not approved at the base needs a licence: a new approval tied to a
ledger row quoting its verbatim, citing a change record added since the base that holds the claim's complete
statement; (C) every claim approved at the base that is no longer approved is accounted for, by a declared retirement
("retirements" in theory/claims-bindings.json), a licensed successor, a licensed revision in place or a new reject
ruling. Both rules run in `check`, `build` and `check --statements`. The complete words also replace the windows of
condition (h). During an open merge of main the base is the commit being merged; where git cannot say what the base is,
the checks stop (fail_closed). See "approved claims and their licence" below.

Paths are relative to the repository root. (In canonicle they were relative to oversight/obelisk/,
Will #hermes 1560230370564120599. The 'approvals' command still reads SOURCE_AUDIT_PATH from the
canonicle layout; 'check' and 'build' do not read it.)

Commands:
  python3 .github/scripts/claims_register.py check   # CI: fail on a stale register or refused-entries file (run
      # `make pins`), bad records, a register that breaks its history rules, or a refused entry new since the base
  python3 .github/scripts/claims_register.py check --statements [--rebuild-out NEW_FILE]
      # tracker #57: compare statement, status, approval key and quote, and row existence, by claim
      # id; the rebuild goes to a scratch file outside the repository and the register is never
      # written. Hand-added fields (tc_applied, tc_note, notes) are ignored; H-001 to H-017 are reported
      # as pointer rows, not compared. Lines the builder refuses (tracker #68) are listed and
      # fingerprinted as 'refused'; amended lines bound to their rows (tracker #211) are listed and
      # fingerprinted apart ('amendments sha256'), not counted. Exit 0 pass, 1 differ, 2 incomplete (and when git
      # cannot say what the base is), 3 register changed, 4 crash, 5 refused --rebuild-out, 6 a rule on approved
      # claims broken (tracker #219, #224: the same two rules plain `check` runs).
  python3 .github/scripts/claims_register.py check --citations
      # tracker #68: every TC- and W- id cited in a hand-written field (tc_applied, tc_note, any field
      # the builder never emits, and note / revised_from / carrier_note) must exist as
      # theory/changes/TC-<n>-*.md or as a key in theory/APPROVALS.jsonl; every entry of an
      # 'approvals' list must be an APPROVALS key. Never writes. Exit 0 pass, 1 dangling, 3, 4 as above.
  python3 .github/scripts/claims_register.py build   # rewrite theory/CLAIMS.jsonl and theory/CLAIMS-refused.jsonl
      # tracker #214: writes nothing and exits 1 when the register already breaks its history rules, or would.
      # tracker #68: a carrier line carrying a dated note, or sitting where the register holds a row
      # retired by hand, is refused (never minted as a row) and listed with its reason. tracker #211:
      # build writes nothing and exits 1 only while a refusal would retire a live register row at its
      # line (stranded_rows); other refused lines stay unregistered, as listed.
  python3 .github/scripts/claims_register.py approvals --rulings PATH
      # local only: refresh theory/APPROVALS.jsonl from the private RULINGS.jsonl

Standard library only. No model code runs here.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import sys
from dataclasses import dataclass, field
from pathlib import Path

PROGRAM = Path(__file__).resolve().parents[2]
OBELISK = PROGRAM

CP_PATH = "theory/CURRENT-POSITION.md"
RULES_PATH = "theory/formalization/RULES.md"
SOURCE_MAP_PATH = "theory/current-source/SOURCE-MAP.json"
SOURCE_AUDIT_PATH = "../records/obelisk/source-audit/REGISTER.json"
APPROVALS_PATH = "theory/APPROVALS.jsonl"
BINDINGS_PATH = "theory/claims-bindings.json"
COMPARISON_PATH = "design/THEORY-TEXT-COMPARISON.md"
THEORY_PATH = "theory/THEORY.md"
CLAIM_MAP_PATH = "theory/proofs/claim-map.json"
REGISTER_PATH = "theory/CLAIMS.jsonl"
LEAN_PATH = "theory/proofs/lean"

S_KEY = re.compile(r"\bS(\d{1,3})(?:\s*[–-]\s*S?(\d{1,3}))?\b")
C_KEY = re.compile(r"\bC(\d{2})(?:\s*[–-]\s*C?(\d{2}))?\b")
M_KEY = re.compile(r"\bM(\d{1,3})\b")
W_KEY = re.compile(r"\bW-?(\d{3})\b")
G_KEY = re.compile(r"\bG(\d{2})\b")
KEY_BRACKET = re.compile(r"\s*\[([^\[\]]*\b(?:S\d|C\d\d|M\d|W-?\d{3})[^\[\]]*)\]\s*$")
# tracker #211 (P3): a ruling tag inside a carrier paragraph, followed by more text: the paragraph is registered
# one tagged segment at a time (split_at_tags). A Markdown link "[TC-020](changes/...)" is not a tag.
INLINE_TAG = re.compile(r"\[([^\[\]]*\b(?:S\d|C\d\d|M\d|W-?\d{3})[^\[\]]*)\](?!\()")
# A trailing bracket that names a W- key in some form. When KEY_BRACKET does not read it (a placeholder such as
# "[W-(key assigned in theory/APPROVALS.jsonl)]", or "W-12"), the tag is unresolved and the segment is refused.
TAG_LIKE_END = re.compile(r"\[([^\[\]]*\bW-[^\[\]]*)\]\s*$")
BOLD_HEADING = re.compile(r"^\*\*([^*]+)\*\*$")
RECORD_ID = re.compile(r"^(H|C|I|E|L|TC)-(\d{3,})$")
LINK_ID = re.compile(r"\b(TC|H|C|I|E|L)-(\d{3,})(?:/P\d+|@[\w.\-]+)?\b")
RUN_DIR = re.compile(r"^\d{8}-run-\d{2}$")
# Record files start with their identifier. README.md, TEMPLATE*.md and source lists are not records.
RECORD_FILE = re.compile(r"^(H|C|I|E|L|TC)-\d{3,}")

RECORD_TYPES = {
    "H": {
        "required": ["id", "status", "kind", "aliases", "from", "needs", "rivals", "tested-in", "corroboration"],
        "statuses": {"proposed", "specified", "under-test", "corroborated", "refuted", "inconclusive", "insufficient-evidence", "withdrawn", "superseded"},
        "links": ["from", "needs", "rivals", "tested-in"],
    },
    "C": {
        "required": ["id", "status", "aliases", "claim-map", "lean", "assumptions"],
        "statuses": {"open", "proved", "disproved", "withdrawn", "adopted"},
        "links": [],
    },
    "I": {
        "required": ["id", "status", "quantity", "scope", "rung", "code", "models", "qualified-by"],
        "statuses": {"draft", "in-qualification", "qualified", "failed", "retired"},
        "links": ["qualified-by"],
    },
    "E": {
        "required": ["id", "status", "tests", "uses", "axiom", "corpus-role", "freeze"],
        "statuses": {"draft", "frozen", "running", "complete", "aborted", "held"},
        "links": ["tests", "uses"],
    },
    "L": {
        "required": ["id", "status", "from", "level", "produces"],
        "statuses": {"open", "routed"},
        "links": ["from", "produces"],
    },
    "TC": {
        "required": ["id", "status", "from", "touches", "level", "ruling"],
        "statuses": {"draft", "with-Will", "ruled", "applied", "declined"},
        "links": ["from", "touches"],
    },
}
# The first folder of each kind holds its README index. Only folders inside this repository
# (tracker #41): the canonicle sibling home ../experiments/ (H-, L-, I-, E-) is not part of it.
RECORD_FOLDERS = {
    "C": ("theory/conjectures",),
    "TC": ("theory/changes",),
}
APPLICATION_FOLDERS: tuple[str, ...] = ()
EXPERIMENT_FOLDERS: tuple[str, ...] = ()


# ---------------------------------------------------------------- utilities


def collapse(text: str) -> str:
    return " ".join(text.split())


def read(rel: str, root: Path = OBELISK) -> str:
    return (root / rel).read_text(encoding="utf-8")


def expand(pattern: re.Pattern, text: str, prefix: str, width: int = 0) -> list[str]:
    keys = []
    for match in pattern.finditer(text):
        start = int(match.group(1))
        end = int(match.group(2)) if match.re.groups >= 2 and match.group(2) else start
        if end < start or end - start > 20:
            end = start
        for n in range(start, end + 1):
            keys.append(f"{prefix}{n:0{width}d}" if width else f"{prefix}{n}")
    return keys


def unique(items):
    seen = []
    for item in items:
        if item not in seen:
            seen.append(item)
    return seen


def match_key(kind: str, text: str) -> str:
    return hashlib.sha256(f"{kind}\0{collapse(text)}".encode()).hexdigest()[:16]


# ---------------------------------------------------------------- positions that move (tracker #214)
#
# The register records where each carrier row sits (carriers[].lines). Those numbers are derived: they move when
# lines are added above. Nothing the builder decides may depend on them. Where a rule needs "the same place as
# before" (a dated amendment bound to its row, a refused line that would strand a row), the recorded line is
# carried to the current text through the lines whose text is unchanged (LineMap). Bindings never name a line:
# they quote the text they bind (resolve_anchor).


def longest_increasing(pairs: list[tuple[int, int]]) -> list[tuple[int, int]]:
    """The longest run of (old, new) pairs increasing in both, ties broken toward the earliest; deterministic."""
    pairs = sorted(set(pairs))
    best: list[list[tuple[int, int]]] = []
    for pair in pairs:
        chain = max((c for c in best if c[-1][0] < pair[0] and c[-1][1] < pair[1]), key=len, default=[])
        best.append(chain + [pair])
    return max(best, key=len, default=[])


class LineMap:
    """tracker #214: where a line the register recorded is in the current carrier.

    Anchors are the lines whose text is the recorded statement of exactly one live row and of exactly one current
    block; a moved paragraph that breaks the order is dropped (longest_increasing). A recorded line that is an anchor
    maps to its new line. A line between two anchors that moved by the same amount moved by that amount too. Any
    other line may be anywhere between its neighbouring anchors, and ``lines`` returns that whole stretch, so a rule
    that uses it errs toward finding the row, never toward losing it. With no anchors at all, lines do not move.
    """

    def __init__(self, anchors: list[tuple[int, int]], last: int):
        chain = longest_increasing(anchors)
        self.old = [o for o, _ in chain]
        self.new = [n for _, n in chain]
        self.last = last

    def lines(self, old: int) -> range:
        import bisect

        if not self.old:
            return range(old, old + 1)
        i = bisect.bisect_left(self.old, old)
        if i < len(self.old) and self.old[i] == old:
            return range(self.new[i], self.new[i] + 1)
        before, after = i - 1 >= 0, i < len(self.old)
        if before and after and self.new[i - 1] - self.old[i - 1] == self.new[i] - self.old[i]:
            moved = old + self.new[i] - self.old[i]
            return range(moved, moved + 1)
        low = self.new[i - 1] + 1 if before else 1
        high = self.new[i] - 1 if after else max(self.last, low)
        return range(low, high + 1)

    def exact(self, old: int) -> int | None:
        found = self.lines(old)
        return found[0] if len(found) == 1 else None


def line_maps(previous: list[dict], current: dict[str, list[tuple[int, str]]],
              last: dict[str, int]) -> dict[str, LineMap]:
    """One LineMap per carrier path, from the live rows' recorded (line, statement) and the current (line, text)."""
    maps = {}
    for path, blocks in current.items():
        old: dict[str, set[int]] = {}
        for row in previous:
            if row.get("status") not in LIVE:
                continue
            for carrier in row.get("carriers", []):
                if carrier.get("path") == path and carrier.get("lines"):
                    old.setdefault(collapse(row.get("statement") or ""), set()).add(carrier["lines"][0])
        new: dict[str, set[int]] = {}
        for line, text in blocks:
            new.setdefault(collapse(text), set()).add(line)
        anchors = [(next(iter(old[t])), next(iter(lines))) for t, lines in new.items()
                   if t and len(lines) == 1 and len(old.get(t, ())) == 1]
        maps[path] = LineMap(anchors, last.get(path, 0))
    return maps


def moved_refs(row: dict, maps: dict[str, LineMap] | None) -> list[tuple[str, int]]:
    """Every current (path, line) at which a recorded carrier line of ``row`` may now be (see LineMap)."""
    out = []
    for path, line in carrier_refs(row):
        found = maps[path].lines(line) if maps and path in maps else range(line, line + 1)
        out.extend((path, n) for n in found)
    return out


# A binding that names a line: "CP L77", or a RULES label the builder numbers by line ("RULES E4 156").
LINE_NUMBERED_REF = re.compile(r"^(CP L\d+|RULES (A not-axiom|E plain|E1 added|E3 note|E4|E5|E6) \d+)$")
MIGRATION_HINT = "records/runs/20261113-stable-refs/migrate.py"
STALE_LINE = f"{REGISTER_PATH} is stale: run `make pins` (python3 .github/scripts/claims_register.py build)"


def anchor_label(anchor: dict) -> str:
    short = {CP_PATH: "CP", RULES_PATH: "RULES", THEORY_PATH: "THEORY"}.get(anchor.get("path"), anchor.get("path"))
    section = f" §{anchor['section']}" if anchor.get("section") else ""
    return f"{short}{section} \"{short_text(anchor.get('text') or '', 70)}\""


def short_text(text: str, width: int) -> str:
    flat = collapse(text)
    return flat if len(flat) <= width else flat[: width - 3] + "..."


def resolve_anchor(anchor, entries: list[tuple[str, str, str, str]]) -> tuple[str | None, str | None]:
    """tracker #214: (key, None) for the one carrier entry an anchor quotes, or (None, problem).

    An anchor is {"path": carrier, "text": exact words of the bound claim, "section": optional heading}. Each entry
    is (path, section, text, key). Whitespace is compared collapsed, so rewrapping a paragraph does not move it.
    """
    if not isinstance(anchor, dict) or not isinstance(anchor.get("path"), str) \
            or not isinstance(anchor.get("text"), str) or not collapse(anchor["text"]):
        return None, f"binding {anchor!r} is not an anchor {{path, text[, section]}}"
    words = collapse(anchor["text"])
    # tracker #214, review finding 3: the quote must be the first words of the block it binds. A match anywhere in a
    # block let a reworded claim's binding move silently to another block that happened to contain the same words.
    found = unique(key for path, section, text, key in entries
                   if path == anchor["path"] and (not anchor.get("section") or section == anchor["section"])
                   and collapse(text).startswith(words))
    if len(found) == 1:
        return found[0], None
    if not found:
        return None, (f"bound text {anchor_label(anchor)} is not in {anchor['path']} as the first words of a block: "
                      "the claim it binds was changed or removed; quote its current words in "
                      "theory/claims-bindings.json")
    return None, f"bound text {anchor_label(anchor)} is ambiguous: it is in {len(found)} carrier blocks; quote more words"


def theory_span(text: str, quoted: str) -> tuple[tuple[int, int] | None, str | None]:
    """tracker #214: the (first, last) lines of the one exact occurrence of ``quoted`` in THEORY.md, or a problem."""
    if not isinstance(quoted, str) or not quoted.strip():
        return None, "no text to find"
    count = text.count(quoted)
    if count != 1:
        return None, f"{'not in' if not count else f'{count} times in'} {THEORY_PATH}: {short_text(quoted, 70)!r}"
    start = text.index(quoted)
    first = text[:start].count("\n") + 1
    return (first, first + quoted.count("\n")), None


# ---------------------------------------------------------------- tracked files (tracker #214)


def tracked_files(root: Path) -> set[str] | None:
    """Paths git tracks under ``root`` (the index, so staged files count), relative to root; None when git cannot
    say (not a repository, no git), and then callers read the folder as before rather than hide committed files."""
    import subprocess

    try:
        # Run from root, git lists the paths under it relative to it.
        result = subprocess.run(["git", "-C", str(root), "ls-files", "-z"], capture_output=True, timeout=60,
                                check=False)
    except (OSError, ValueError, subprocess.SubprocessError):
        return None
    if result.returncode != 0:
        return None
    return {name for name in result.stdout.decode("utf-8", "replace").split("\0") if name}


# ---------------------------------------------------------------- history rules (tracker #214, review finding 1)
#
# The builder takes the committed register as input for what the carriers cannot give it: which CL- id a statement
# holds (assign_ids, by match key), the rows already retired (copied as recorded) and the fields written by hand
# (carried forward by id). Those parts of theory/CLAIMS.jsonl are source data, not derived, and a hand edit of them
# survives a rebuild. Until tracker #214 the pins guarded them (REGISTER_SNAPSHOT, KNOWN_*), re-pinned by hand. Now plain
# `check` and `build` compare the register with its own history in git (history_errors). The committed registers it is
# compared with are the one at the base, the one at HEAD and, during a merge, the one at MERGE_HEAD (recheck R2-3: rows
# minted or retired on a branch are held too):
#   (i)   every id in one of them is still present: an id stays reserved, and its row stays (except a row rule (v)
#         names, which is removed by hand);
#   (ii)  every CL- id, and every row retired in one of them, keeps its statement (whitespace collapsed), unless a CL-
#         row now carries revised_from naming the statement it replaced (a revise ruling, or a hand revision under a
#         change record, as TC-021's);
#   (iii) a row retired in any of them stays retired, whatever its other fields (recheck R2-1: a hand flip of status
#         brought a withdrawn claim back as approved). Nothing gives such an id back: a rebuild that would (its words in a
#         carrier again, its claim-map id or record back) stops, and a person settles it. Only a retirement that was never
#         committed (`make pins` after an edit, the edit undone before a commit) is undone by the builder;
#   (iv)  fields written by hand stay (recheck R2-2): tc_applied, tc_note and notes may be added, never changed or
#         removed; revised_from and carrier_note are never removed; a retired row keeps every other field too, its
#         provenance note among them;
#   (v)   a row is retired only if the register at the base holds it, or a register committed since the base held it
#         live (HEAD's history and, during a merge, MERGE_HEAD's, side branches included): a row that was never live is
#         never retired. The builder drops a row that was never committed instead (assign_ids); a row committed only as
#         retired is named, and is removed by hand.
# The base is checked whatever the others hold. HEAD and MERGE_HEAD are compared where their row differs from the base's,
# and during a merge a row has to keep to only one of the two under (ii) and (iv), since each side may have minted the
# same number; (i), (iii) and (v) hold against all of them. The base is the merge-base of HEAD with main; with no main
# ref, HEAD's first parent (HEAD itself when it has none); the output names which. Live claim-map rows (ids from
# theory/proofs/claim-map.json) and record rows (C-, H-) are not under (ii): their statements are derived at every build
# from claim-map.json, the bound carrier line and the record file, so a hand change to them in the register is undone by
# `make pins`, and an approved rewording changes them legitimately.

HISTORY_PREFIX = "REGISTER HISTORY:"
BASE_REFS = ("main", "origin/main")
REFUSED_PATH = "theory/CLAIMS-refused.jsonl"
KEPT_FIELDS = ("revised_from", "carrier_note")  # recheck R2-2: never removed once a committed register holds them


def git_text(root: Path, *args: str) -> str | None:
    """stdout of ``git -C root args``, or None when git cannot answer."""
    import subprocess

    try:
        result = subprocess.run(["git", "-C", str(root), *args], capture_output=True, timeout=60, check=False)
    except (OSError, ValueError, subprocess.SubprocessError):
        return None
    return result.stdout.decode("utf-8", "replace") if result.returncode == 0 else None


def git_commit(root: Path, rev: str) -> str | None:
    found = git_text(root, "rev-parse", "--verify", "--quiet", f"{rev}^{{commit}}")
    return found.strip() if found and found.strip() else None


def jsonl_at(root: Path, rev: str, path: str) -> list[dict] | None:
    """The rows of a JSON-lines file as committed at ``rev``; None when it is not there."""
    text = git_text(root, "show", f"{rev}:{path}")
    if text is None:
        return None
    return [json.loads(line) for line in text.splitlines() if line.strip()]


@dataclass
class History:
    """What the history rules compare with: the base commit and how it was chosen, its register, the registers at HEAD
    and MERGE_HEAD where those are other commits (``tips``, as (label, rows)), the ids any of them holds
    (``committed``), and the ids live in some register committed since the base (``live_since``; None when git cannot
    say, and then rule (v) falls back to ``committed``)."""
    base: str | None
    how: str
    base_rows: list | None = None
    committed: set | None = None
    merging: bool = False
    tips: list = field(default_factory=list)
    live_since: set | None = None


def main_ref(root: Path) -> tuple[str | None, str]:
    """tracker #219, GR4 finding 3: (the ref that names main, how it was found), or (None, why not). Local `main` when
    there is one; else `<remote>/main` for the remotes that have one, when they all name the same commit (this project's
    remote is `neworigin`, not `origin`); else none. Never HEAD or its parent."""
    if git_commit(root, "main"):
        return "main", "local main"
    listed = git_text(root, "for-each-ref", "--format=%(refname:short) %(objectname)", "refs/remotes/*/main") or ""
    remote = [line.split() for line in listed.splitlines() if len(line.split()) == 2]
    if not remote:
        return None, ("there is no local main and no remote's main: fetch main, or create a local main "
                      "(`git branch main <remote>/main`)")
    if len({commit for _, commit in remote}) > 1:
        return None, ("the remotes name different commits as main (" + ", ".join(f"{ref} {commit[:8]}" for ref, commit
                                                                         in remote) + "): create a local main from the "
                      "one meant (`git branch main <remote>/main`)")
    return remote[0][0], f"{remote[0][0]} (no local main)"


def history_base(root: Path) -> tuple[str | None, str]:
    """tracker #214: (commit, how it was chosen) that history checks compare the tree with: the merge-base of HEAD
    with main (main_ref: local main, else a remote's main); during an open merge of a commit main holds, that commit;
    (None, why) when git cannot say. tracker #219, GR4 finding 3: there is no fallback to HEAD's first parent, which
    made the branch's own last commit the base and passed what it held. Shared with check_governance.py."""
    top = git_text(root, "rev-parse", "--show-toplevel")
    if top is None or Path(top.strip()).resolve() != Path(root).resolve():
        return None, "git cannot say (not the top of a git working tree)"
    head = git_commit(root, "HEAD")
    if head is None:
        return None, "no commit yet"
    ref, how = main_ref(root)
    if ref is None:
        return None, how
    merging = git_commit(root, "MERGE_HEAD")
    # tracker #219, GR3 finding 4: during an open merge of main (or of a commit main already holds) into a branch, the
    # base is the commit being merged, so work already on main is never judged as the branch's.
    if merging and git_text(root, "merge-base", "--is-ancestor", merging, ref) is not None:
        return merging, (f"MERGE_HEAD ({merging[:8]}), the commit being merged, which {ref} holds (a merge is in "
                         "progress)")
    found = git_text(root, "merge-base", "HEAD", ref)
    if found and found.strip():
        return found.strip(), f"the merge-base of HEAD with {ref} ({found.strip()[:8]}; main is {how})"
    return None, f"HEAD and {ref} have no common commit"


def live_since_base(root: Path, base: str, tips: list[str]) -> set | None:
    """Recheck R2-3 (the walk): the ids live in some version of the register committed since the base, on the way to
    each of ``tips`` (side branches included: every commit in base..tip that changed the register). None when git
    cannot say."""
    live: set = set()
    for tip in tips:
        listed = git_text(root, "log", "--full-history", "--format=%H", f"{base}..{tip}", "--", REGISTER_PATH)
        if listed is None:
            return None
        for commit in listed.split():
            live |= {r.get("id") for r in jsonl_at(root, commit, REGISTER_PATH) or [] if r.get("status") != "retired"}
    return live


def register_history(root: Path) -> History:
    """tracker #214: what the history rules compare with (see above), or a History with base None saying why there is
    none."""
    base, how = history_base(root)
    if base is None:
        return History(None, how)
    history = History(base, how, base_rows=jsonl_at(root, base, REGISTER_PATH))
    at_head = jsonl_at(root, "HEAD", REGISTER_PATH)
    if at_head is not None:
        committed = {r.get("id") for r in at_head}
        walked = ["HEAD"]
        if git_commit(root, "HEAD") != base:
            history.tips.append(("HEAD", at_head))
        merge_head = git_commit(root, "MERGE_HEAD")
        if merge_head:
            history.merging = True
            at_merge = jsonl_at(root, merge_head, REGISTER_PATH) or []
            committed |= {r.get("id") for r in at_merge}
            history.tips.append(("MERGE_HEAD", at_merge))
            walked.append(merge_head)
        committed |= {r.get("id") for r in history.base_rows or []}
        history.committed = committed
        history.live_since = live_since_base(root, base, walked)
    return history


def revision_of(old: dict, new: dict) -> bool:
    """True when ``new`` carries revised_from naming the statement ``old`` had, or the one ``old`` itself replaced."""
    replaced = collapse(new.get("revised_from") or "") if isinstance(new.get("revised_from"), str) else ""
    return bool(replaced) and replaced in {collapse(old.get("statement") or ""), collapse(old.get("revised_from") or "")}


def extends(old, new) -> bool:
    """True when ``new`` keeps everything ``old`` holds and only adds to it (recheck R2-2): a dict keeps every key with
    a value that extends the old one, a list keeps the old items as its first items, a string keeps the old text as its
    start; anything else is equal. tc_applied and tc_note are dicts to which a later change record adds an "addendum"
    key (TC-025 onward, 2026-10-29 to 2026-11-11); an addition passes, a removal or a rewording does not."""
    if isinstance(old, dict):
        return isinstance(new, dict) and all(key in new and extends(value, new[key]) for key, value in old.items())
    if isinstance(old, list):
        return isinstance(new, list) and new[:len(old)] == old
    if isinstance(old, str):
        return isinstance(new, str) and new.startswith(old)
    return old == new


def shown(value) -> str:
    return short(json.dumps(value, ensure_ascii=False, sort_keys=True), 120)


def stays_retired_line(rid: str, at: str, new: dict, tail: str) -> str:
    return (f"{HISTORY_PREFIX} {rid} is retired at {at}, and is {new.get('status')} {tail.strip() or 'now'}: a row "
            "retired in a committed register stays retired, whatever its other fields")


def row_errors(old: dict, new: dict, at: str, tail: str, status: bool = True) -> list[str]:
    """Rules (ii) to (iv) for one row: ``old`` as a committed register holds it (``at`` names which), ``new`` as it is
    now (``tail`` "") or in the rebuild (``tail`` " in the rebuild"). ``status`` False leaves rule (iii) to the caller."""
    rid, out = old.get("id"), []
    retired = old.get("status") == "retired"
    if status and retired and new.get("status") != "retired":
        out.append(stays_retired_line(rid, at, new, tail))
    before, after = old.get("statement") or "", new.get("statement") or ""
    if (retired or str(rid).startswith("CL-")) and collapse(before) != collapse(after) and (
            retired or not revision_of(old, new)):
        rule = ("a retired row keeps its words" if retired else
                "a CL- id keeps its statement unless the row carries revised_from naming the words it replaced")
        out.append(f"{HISTORY_PREFIX} {rid}'s statement differs from its statement at {at}{tail} ({rule}): "
                   f"{short(word_diff(before, after), 240)}")
    for name in HAND_ADDED_FIELDS:
        if name in old and not (name in new and extends(old[name], new[name])):
            what = "is gone" if name not in new else f"is now {shown(new[name])}"
            out.append(f"{HISTORY_PREFIX} {rid}'s {name} at {at} was {shown(old[name])} and {what}{tail} (a field "
                       "written by hand may be added, or added to, never changed or removed)")
    for name in KEPT_FIELDS:
        if name in old and name not in new:
            out.append(f"{HISTORY_PREFIX} {rid}'s {name} at {at} is gone{tail} (revised_from and carrier_note are never "
                       f"removed): it was {shown(old[name])}")
    if retired:
        settled = {"id", "statement", "status", *HAND_ADDED_FIELDS} | {n for n in KEPT_FIELDS if n not in new}
        changed = sorted(n for n in set(old) | set(new) if n not in settled and old.get(n) != new.get(n))
        if changed:
            shown_fields = "; ".join(f"{n}: {shown(old.get(n))} -> {shown(new.get(n))}" for n in changed[:3])
            out.append(f"{HISTORY_PREFIX} {rid} is retired at {at}; changed{tail}: {shown_fields} (a retired row keeps "
                       "every field; only tc_applied, tc_note or notes may be added)")
    return out


def history_errors(rows: list[dict], history: History, where: str = "now", declared: set | None = None) -> list[str]:
    """tracker #214, review finding 1 and its recheck (R2-1 to R2-3): rules (i) to (v) above, one line per row that
    breaks one, naming the row and the committed register it breaks them against. ``where`` is "now" for the register
    as it is, or "in the rebuild" for what `build` would write.

    tracker #219, GR4 finding 4: ``declared`` holds the ids a retirement in the bindings declares now. Such a row's note
    is written by `build` from the declaration (retired_row), so against HEAD's or MERGE_HEAD's register only, never the
    base's, the note of a row retired there under a declaration (retirement_ruling) may differ; every other field is held
    as before. A row retired at the base keeps every field, its note included."""
    out: list[str] = []
    now: dict = {}
    for row in rows:
        now.setdefault(row.get("id"), row)
    tail = "" if where == "now" else f" {where}"
    at_base = f"the base, {history.how}"
    base = {r.get("id"): r for r in history.base_rows or []}
    tips = [(label, {r.get("id"): r for r in tip_rows}) for label, tip_rows in history.tips]
    # Rule (v), committed: a row that a tip holds only as retired, and that no register since the base held live.
    never_live = set()
    if history.live_since is not None:
        never_live = {rid for _, tip in tips for rid, r in tip.items()
                      if r.get("status") == "retired" and rid not in base and rid not in history.live_since}
    # Rule (i).
    gone: set = set()
    for at, held in [(at_base, base)] + tips:
        for rid in held:
            if rid not in now and rid not in gone and rid not in never_live:
                gone.add(rid)
                out.append(f"{HISTORY_PREFIX} {rid} is in {REGISTER_PATH} at {at}, and is gone{tail}: an id stays "
                           "reserved, and its row stays")
    # Rules (ii) to (iv), row by row.
    for rid, new in now.items():
        old = base.get(rid)
        said: set = set()
        if old is not None:
            at_the_base = row_errors(old, new, at_base, tail)
            out += at_the_base
            said = {line.replace(at_base, "@") for line in at_the_base}
        held = [(at, tip[rid]) for at, tip in tips if rid in tip and rid not in never_live]
        # (iii) against every committed register; the base's retirement is already reported above.
        if new.get("status") != "retired" and (old is None or old.get("status") != "retired"):
            retired_at = [at for at, at_tip in held if at_tip.get("status") == "retired"]
            if retired_at:
                out.append(stays_retired_line(rid, retired_at[0], new, tail))
        # (ii) and (iv) where HEAD's (or MERGE_HEAD's) row is not the base's; during a merge, one of them is enough.
        if held and all(at_tip != old for _, at_tip in held):
            def unnoted(row: dict) -> dict:
                return {k: v for k, v in row.items() if k != "note"}
            regenerated = (rid in (declared or ()) and new.get("status") == "retired"
                           and new.get("retirement_ruling"))
            found = [row_errors(unnoted(at_tip) if regenerated and at_tip.get("retirement_ruling") else at_tip,
                                unnoted(new) if regenerated and at_tip.get("retirement_ruling") else new,
                                at, tail, status=False) for at, at_tip in held]
            if all(found):
                # A line the base's comparison already gave (HEAD's row differs from the base's elsewhere, for
                # instance in a carrier line) is not said twice.
                out += [line for (at, _), lines in zip(held, found) for line in lines
                        if line.replace(at, "@") not in said]
    # Rule (v).
    if history.committed is not None:
        places = "HEAD, MERGE_HEAD or the base" if history.merging else "HEAD or the base"
        for row in rows:
            rid = row.get("id")
            if row.get("status") != "retired" or rid in base:
                continue
            if rid in never_live:
                out.append(f"{HISTORY_PREFIX} {rid} is retired{tail}, but the base does not hold it and no register "
                           "committed since the base held it live: a row that was never live is never retired. It was "
                           "committed retired, so restoring from HEAD keeps it: remove the row by hand")
            elif rid not in (history.live_since if history.live_since is not None else history.committed):
                out.append(f"{HISTORY_PREFIX} {rid} is retired{tail}, but no committed register ({places}) holds it: "
                           "a row that was never committed is never retired (a build drops it)")
    return out


def fail_closed(history: History) -> str | None:
    """tracker #219, GR3 finding 8: the message `check`, `build` and `check --statements` stop with when git cannot say
    what the base is, or the base holds no register; None when it can. The rules compare with the base, so without one
    nothing is checked, and nothing passes."""
    if history.base is None:
        return (f"STOPPED: git cannot say what the base is ({history.how}), so the register's rules (its history, new "
                "approved claims, claims that leave) cannot be checked; run this in the repository's git working tree, "
                "with a main branch")
    if history.base_rows is None:
        return (f"STOPPED: the base ({history.how}) holds no {REGISTER_PATH}, so the register's rules cannot be "
                "checked against it")
    return None


def history_scope(history: History) -> str:
    """What the history rules were compared with, for the output."""
    if history.base is None:
        return f"not checked: {history.how}"
    scope = "compared with " + ", ".join([f"the base, {history.how}"] + [label for label, _ in history.tips])
    if history.committed is None:
        return scope + " (HEAD holds no register)"
    if history.live_since is None:
        return scope + " (the registers committed since the base could not be read; rule (v) uses HEAD and the base)"
    return scope + "; rows live in a register committed since the base: read"


HISTORY_REMEDY = (f"These rows of {REGISTER_PATH} are source data the builder carries forward, so `make pins` cannot "
                  f"repair them. Restore the file from HEAD (`git checkout HEAD -- {REGISTER_PATH}`), then run `make "
                  "pins`. Where HEAD itself holds the edit (a rule broken against the base by a committed row, or a row "
                  "committed only as retired), restoring keeps it: put those rows right by hand as the lines above say.")
# Recheck R2-5: plain `check` says so when `make pins` would refuse, instead of naming it as the fix.
WOULD_LINE = (f"{REGISTER_PATH} differs from its rebuild, and `make pins` will refuse to write the rebuild: it would "
              "break the register's history rules:")
WOULD_REMEDY = (f"`make pins` writes nothing while its rebuild would break these rules. If {REGISTER_PATH} was edited by "
                f"hand, restore it from HEAD (`git checkout HEAD -- {REGISTER_PATH}`) and run `make pins` again. If it "
                "still stops, the change is in what the register is built from (the carriers, "
                "theory/proofs/claim-map.json, the records or theory/APPROVALS.jsonl): for instance the words of a "
                "retired row are in a carrier again, or a retired claim-map id or record is back. A retired row stays "
                "retired, so a person settles it.")


# ---------------------------------------------------------------- refused entries (tracker #214, review finding 2)
#
# The lines the builder refuses (tracker #68) get no register row, and a person settles each. Until tracker #214 the
# pinned difference count and fingerprint made a new one fail check_all. Now `make pins` (build) writes them, by their
# words and without line numbers, to theory/CLAIMS-refused.jsonl; plain `check` requires that file to be the
# rebuild's (as for the register), and plain `check` and `check --statements` fail on any refused entry that is not in
# that file as it is at the base (known_refused). The 19 entries of 2026-11-13 are the known state.

# RULES labels the builder numbers by line ("RULES E4 156") lose the number; a reason's "path:line" loses the line.
SECTION_LINE_NUMBER = re.compile(r"^(RULES (?:A not-axiom|E plain|E1 added|E3 note|E4|E5|E6)) \d+$")
REASON_LINE_NUMBER = re.compile(r"(\.md):\d+(?:#\d+)?")
REFUSED_STALE_LINE = f"{REFUSED_PATH} is stale: run `make pins` (python3 .github/scripts/claims_register.py build)"
NEW_REFUSED_PREFIX = "NEW REFUSED ENTRY:"
NEW_REFUSED_COUNT = "refused entries not known at the base: "
# tracker #219: the one sentence the remedy gains for a declared rewording.
REWORDING_REMEDY = ("Only if it rewords a refused entry known at the base, in the same section, under a NEW approval "
                    "of his (a key this branch adds to theory/APPROVALS.jsonl) whose row cites a NEW change record "
                    "(a file this branch adds) that names the approval and quotes the new words around every change "
                    "with three unchanged words on each side, may it instead be declared in refused_rewordings in "
                    "theory/claims-bindings.json (carrier, from_text, from_sha256, to_text, to_sha256, approval, tc, "
                    "reason; the sha256 of each entry's complete collapsed words).")


def refused_entry(entry: dict) -> dict:
    """One refused entry as written to theory/CLAIMS-refused.jsonl: identified by its words, never by a line."""
    row = entry["row"]
    out: dict = {"kind": entry["kind"]}
    if entry["kind"] == "carrier":
        path = entry["refs"][0][0] if entry.get("refs") else (row.get("carriers") or [{}])[0].get("path")
        section = next((c.get("section") for c in row.get("carriers", []) if c.get("path") == path), None)
        out["path"] = path
        out["section"] = SECTION_LINE_NUMBER.sub(r"\1", section) if isinstance(section, str) else section
    else:
        out["id"] = entry["label"]
    out["text"] = collapse(row.get("statement") or "")
    out["would_be"] = entry.get("status")
    out["approval"] = entry.get("approval")
    out["reasons"] = [REASON_LINE_NUMBER.sub(r"\1", reason) for reason in entry.get("reasons", [])]
    return out


def refused_identity(entry: dict) -> tuple[str, str, str]:
    """What makes a refused entry the same one: its kind, its carrier (or claim-map id) and its words."""
    return (entry.get("kind") or "", entry.get("path") or entry.get("id") or "", entry.get("text") or "")


def render_refused(refused: list[dict], provenance: dict | None = None) -> str:
    """theory/CLAIMS-refused.jsonl. tracker #219: ``provenance`` (Rewordings.provenance) adds, to an entry accepted
    under a declared rewording, what it was reworded from and the approval and change record it was declared against."""
    entries = sorted(({**refused_entry(e), **(provenance or {}).get(refused_identity(refused_entry(e)), {})}
                      for e in refused), key=lambda e: (e["kind"] != "carrier", refused_identity(e)))
    return "".join(json.dumps(e, ensure_ascii=False, sort_keys=True) + "\n" for e in entries)


def known_refused(root: Path, history: History) -> tuple[list[dict] | None, str]:
    """The refused entries known at the base, and where they come from.

    The file at the base when it is there. When the base has no such file, the version of the first commit after the
    base that added it (the branch that introduces the file establishes the known state with it). When no commit holds
    it yet, (None, why): the tree being checked establishes it, and nothing is new. When git cannot say, (None, why).
    """
    if history.base is None:
        return None, f"not checked: {history.how}"
    at_base = jsonl_at(root, history.base, REFUSED_PATH)
    if at_base is not None:
        return at_base, f"{REFUSED_PATH} at the base, {history.how}"
    added = (git_text(root, "log", "--reverse", "--diff-filter=A", "--format=%H", f"{history.base}..HEAD", "--",
                      REFUSED_PATH) or "").split()
    if added:
        return (jsonl_at(root, added[0], REFUSED_PATH) or [],
                f"{REFUSED_PATH} as commit {added[0][:8]} added it (the base, {history.how}, has no such file)")
    return None, (f"none yet: no commit since the base ({history.how}) holds {REFUSED_PATH}, so this tree establishes "
                  "the known state")


def new_refused(current: list[dict], known: list[dict] | None) -> list[dict]:
    if known is None:
        return []
    seen = {refused_identity(e) for e in known}
    return [e for e in current if refused_identity(e) not in seen]


def refused_remedy(entry: dict) -> str:
    """What settles a refused entry, by where it is (recheck R2-6): cp_span_approvals binds CURRENT-POSITION spans
    only, so for a line of any other carrier the tag is the remedy."""
    if entry["kind"] != "carrier":
        return "settle the carrier line it is bound to, which is refused too"
    if entry.get("path") == CP_PATH:
        return (f"tag the sentence with the W- key of the approval that governs it, or bind it in cp_span_approvals in "
                f"{BINDINGS_PATH}")
    return "tag the sentence with the W- key of the approval that governs it"


def new_refused_lines(entries: list[dict], how: str) -> list[str]:
    out = []
    for e in entries:
        where = (f"{e['path']}" + (f" ({e['section']})" if e.get("section") else "") if e["kind"] == "carrier"
                 else f"claim-map {e['id']}")
        out.append(f"{NEW_REFUSED_PREFIX} {where}: \"{short(e['text'], 140)}\" ({'; '.join(e['reasons'])}). It is not "
                   f"among the refused entries known at {how}, so it has no register row and no approval bound to it. "
                   f"A person settles it: {refused_remedy(e)}. `make pins` does not settle it. {REWORDING_REMEDY}")
    return out


# ---------------------------------------------------------------- declared rewordings (tracker #219)
#
# Will's word of 2026-11-14 (ledger dec-20261114-b7231f99-msg-8643, "Yes, add that"), answering "Let the guard accept
# a reworded line when it is declared against your approval?": the guard accepts a refused entry that is not in the
# known set at the base only when it is declared in theory/claims-bindings.json (refused_rewordings), the declaration
# names an approval and a change record, and it replaces a refused entry that was already known at the base. Anything
# else new still fails.
#
# After starscream's review (records/runs/20261113-stable-refs/review-219-GR.md, verdict hold) the path is made that
# narrow in fact: a declaration pins the complete words of both entries (sha256 of the collapsed text), the change
# record is one touched since the base that names the approval and quotes every run of three or more words the new
# entry adds, the approval row cites that change record, the two entries are in the same section of the same carrier,
# a declaration already at the base can only be spent, and every W- or TC- key the new entry carries resolves and was
# already the old entry's, the declaration's own, or cited by the change record. Conditions (a) to (j) below.
#
# After its recheck (review-219-GR2, plants N1, N2, N4, N5b and N8 passed by touching TC-044, the change record
# already applied on main under W-105): the change record must be a file ADDED since the base, not one modified there,
# and the approval a key ABSENT from theory/APPROVALS.jsonl at the base (condition (k)); and "quotes every run of three
# or more inserted words" is replaced by windows: for every insert, replace or delete, the record holds the new words
# around it with three unchanged words on each side. An approval and change record already on main license nothing
# further.
#
# After the third recheck (review-219-GR3, finding 5 and the head's brief, point B): the windows are replaced by the
# complete new words. The change record contains the new entry's complete text, whitespace collapsed (contains_words), as
# the rule on approved claims requires of an approved row's statement. And (k) also requires the new approval to be tied
# to the ledger (ledger_problem; GR3 finding 6).

REWORDINGS_KEY = "refused_rewordings"
REWORDING_FIELDS = ("carrier", "from_text", "from_sha256", "to_text", "to_sha256", "approval", "tc", "reason")
REWORDING_PREFIX = "REWORDING DECLARATION REFUSED:"
# The fields `make pins` adds to a declared rewording's entry in theory/CLAIMS-refused.jsonl.
REWORDED_FIELDS = ("reworded_from", "reworded_approval", "reworded_tc")
KEY_PATTERN = re.compile(r"(?<![\w-])(W-\d+|TC-\d+)(?!\d)")
# The kinds of refusal reason refuse_noted and refused_claim_map write; condition (e) compares kinds, and condition (i)
# the W- and TC- keys themselves.
REASON_KINDS = (
    ("dated-note word", re.compile(r"^dated-note word: ")),
    ("change-record reference", re.compile(r"^change-record reference: ")),
    ("W- tag", re.compile(r"^W- tag: ")),
    ("unresolved ruling tag", re.compile(r"^ruling tag .* names no W-NNN key in ")),
    ("untagged tail", re.compile(r"^untagged tail: ")),
    ("untagged note later than its approval", re.compile(r"^its paragraph ends in an untagged note citing ")),
    ("words of a row retired by hand", re.compile(r"^contains the statement of \S+, which the register retired by hand$")),
    ("bound to a refused line", re.compile(r"^bound to refused line ")),
)


def reason_kind(reason: str) -> str:
    """The kind of a refusal reason; a reason of no listed kind is a kind of its own, its whole text."""
    return next((name for name, pattern in REASON_KINDS if pattern.match(reason)), f"other: {reason}")


def text_sha256(text: str) -> str:
    """The sha256 (hex) of an entry's complete words, collapsed as theory/CLAIMS-refused.jsonl writes them."""
    return hashlib.sha256(collapse(text).encode("utf-8")).hexdigest()


def change_windows(old: str, new: str, context: int = 3) -> list[str]:
    """tracker #219 (GR2 finding 2), kept after GR3 for the reviewers' plant scripts
    (records/runs/20261113-stable-refs/evidence/gr3-plants/tools/p8.py calls it); no rule uses it now, since the change
    record holds the complete words (contains_words). The new text's words from ``context`` words before each span that
    differs (difflib.SequenceMatcher, no autojunk, over the collapsed words) to ``context`` words after it."""
    import difflib

    a, b = collapse(old).split(), collapse(new).split()
    return [" ".join(b[max(0, j1 - context):min(len(b), j2 + context)]) for op, _, _, j1, j2 in
            difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes() if op != "equal"]


def text_keys(text: str) -> set[str]:
    return set(KEY_PATTERN.findall(text or ""))


@dataclass
class Rewordings:
    """What the declarations settle: ``provenance`` maps a current refused entry's identity to the fields `make pins`
    writes for it; ``accepted`` holds the identities of new entries accepted under a declaration (not counted as new);
    ``spent`` counts declarations at the base whose rewording is known at the base (inert);
    ``errors`` names each declaration that fails a condition, and which."""
    provenance: dict = field(default_factory=dict)
    accepted: set = field(default_factory=set)
    spent: int = 0
    errors: list = field(default_factory=list)


def pinned(entries: list[dict], carrier: str, words: str, sha: str) -> list[dict]:
    """The refused entries on ``carrier`` (a path, or a claim-map id) whose complete words hash to ``sha`` and open
    with ``words``."""
    words = collapse(words)
    return [e for e in entries if (e.get("path") or e.get("id")) == carrier and (e.get("text") or "").startswith(words)
            and text_sha256(e.get("text") or "") == sha]


def change_record_files(root: Path, tc: str) -> list[Path]:
    if not re.fullmatch(r"TC-\d{3,}", tc):
        return []
    return sorted((root / RECORD_FOLDERS["TC"][0]).glob(f"{tc}-*.md"))


def change_record_exists(root: Path, tc: str) -> bool:
    return bool(change_record_files(root, tc))


def added_since(root: Path, base: str, tip: str | None = None) -> set[str] | None:
    """tracker #219 (GR2 findings 1 and 4): tracked paths ADDED between ``base`` and the working tree (staged files
    included, untracked ones not), or between ``base`` and the commit ``tip``; --diff-filter=A, renames off. A file that
    is only modified is not in it: a change record already at the base licenses nothing further. None when git cannot
    say."""
    out = git_text(root, "diff", "--name-only", "--no-renames", "-z", "--diff-filter=A", base, *([tip] if tip else []),
                   "--")
    return None if out is None else {name for name in out.split("\0") if name}


def approval_keys_at(root: Path, rev: str | None) -> set[str] | None:
    """tracker #219 (GR2 findings 1 and 4): the keys of theory/APPROVALS.jsonl as committed at ``rev``; None when git
    cannot show the file there."""
    if rev is None:
        return None
    text = git_text(root, "show", f"{rev}:{APPROVALS_PATH}")
    if text is None:
        return None
    try:
        return {json.loads(line).get("key") for line in text.splitlines() if line.strip()}
    except ValueError:
        return None


TC_RECORD_FILE = re.compile(r"^theory/changes/(TC-\d{3,})-[^/]*\.md$")


def added_change_records(paths: set[str] | None, read_text) -> dict[str, tuple[str, str]] | None:
    """The change records among ``paths`` (added_since): {TC id: (path, text)}, the text read with ``read_text``."""
    if paths is None:
        return None
    out = {}
    for path in sorted(paths):
        match = TC_RECORD_FILE.match(path)
        text = read_text(path) if match else None
        if match and text is not None:
            out[match.group(1)] = (path, text)
    return out


def declarations_at(root: Path, base: str | None) -> list:
    """The refused_rewordings list in theory/claims-bindings.json as committed at ``base`` ([] when there is none)."""
    if base is None:
        return []
    text = git_text(root, "show", f"{base}:{BINDINGS_PATH}")
    try:
        found = json.loads(text).get(REWORDINGS_KEY, []) if text else []
    except (ValueError, AttributeError):
        return []
    return found if isinstance(found, list) else []


def approval_cites(row: dict, tc: str) -> bool:
    cited = row.get("tc")
    return cited == tc or (isinstance(cited, list) and tc in cited)


def settle_rewordings(root: Path, current: list[dict], known: list[dict] | None, declarations,
                      approvals: "Approvals | None" = None, carried: list[dict] | None = None,
                      base: str | None = None) -> Rewordings:
    """Check each declaration in ``refused_rewordings`` against the refused entries known at the base (``known``), the
    current ones (``current``, as refused_entry writes them) and the declarations committed at ``base``.

    A declaration that is in the bindings file at the base, field for field, is only ever spent: (j) exactly one known
    entry on its carrier is its new entry (to_sha256, to_text) with reworded_approval, reworded_tc and a reworded_from
    that hashes to from_sha256 equal to the declaration's; then it settles nothing and adds that entry's provenance.
    Otherwise it is an error. A declaration that differs from one at the base but shares its carrier and its from_sha256,
    its to_sha256 or both its from_text and to_text is a changed declaration at the base: an error (j).

    A declaration added since the base is accepted only when all hold:
    (a) from_sha256 and from_text pin exactly one known entry on its carrier (its complete words hash to from_sha256 and
        open with from_text);
    (b) that entry is no longer a current one;
    (c) to_sha256 and to_text pin exactly one current entry on its carrier, that entry is not known at the base, and
        from_sha256 differs from to_sha256;
    (d) its approval is a key in theory/APPROVALS.jsonl whose row's tc field cites its tc, and its tc is exactly one
        file theory/changes/<tc>-*.md;
    (e) every kind of reason on the new entry is a kind of reason on the old one;
    (f) no other declaration uses the same old or new entry;
    (g) the old and new entries are in the same section of the same carrier;
    (h) the change-record file is ADDED between the base and the working tree (not merely modified: GR2 finding 1),
        its text contains the approval key, and its text, whitespace collapsed, contains the new entry's complete
        words, whitespace collapsed (contains_words; GR3, the head's point B: the complete words replace the windows);
    (i) every W- and TC- key in the new entry's words resolves (a W- key in theory/APPROVALS.jsonl, a TC- key a file in
        theory/changes/) and is a key of the old entry's words, the declaration's approval or tc, or a key the change
        record's text contains;
    (k) its approval key is absent from theory/APPROVALS.jsonl as committed at the base: the approval is a new one,
        added on this branch (GR2 finding 1), and its row is tied to the ledger (ledger_problem: its input field names a
        ledger row whose quotes contain its verbatim; GR3 finding 6). An approval already on main licenses nothing
        further.
    When git cannot say what is known (``known`` is None), nothing is checked and nothing is new, and an entry keeps the
    provenance that ``carried`` (the working tree's theory/CLAIMS-refused.jsonl) records for it under a declaration, so
    that the file is still its own rebuild."""
    result = Rewordings()
    if known is None:
        current_ids = {refused_identity(e) for e in current}
        for d in declarations if isinstance(declarations, list) else []:
            if not isinstance(d, dict) or not all(isinstance(d.get(k), str) for k in REWORDING_FIELDS):
                continue
            for e in pinned(carried or [], d["carrier"], d["to_text"], d["to_sha256"]):
                if (refused_identity(e) in current_ids and e.get("reworded_approval") == d["approval"]
                        and e.get("reworded_tc") == d["tc"]):
                    result.provenance[refused_identity(e)] = {k: e[k] for k in REWORDED_FIELDS if k in e}
        return result
    if not isinstance(declarations, list):
        result.errors.append(f"{REWORDING_PREFIX} {BINDINGS_PATH}: {REWORDINGS_KEY} is not a list")
        return result
    approvals = approvals or Approvals.load(root)
    ledger = ledger_rows(lambda path: (root / path).read_text(encoding="utf-8") if (root / path).is_file() else None)
    known_ids = {refused_identity(e) for e in known}
    current_ids = {refused_identity(e) for e in current}
    at_base = [d for d in declarations_at(root, base) if isinstance(d, dict)]
    touched: set[str] | None | bool = False  # computed once, on the first declaration that needs it
    base_keys: set[str] | None | bool = False  # likewise
    active: list[tuple[int, dict, dict, dict]] = []
    for index, d in enumerate(declarations):
        label = f"{REWORDING_PREFIX} {BINDINGS_PATH}: {REWORDINGS_KEY}[{index}]"

        def fail(why: str) -> None:
            result.errors.append(f"{label} ({short(str(d.get('to_text', '')), 60)!r}) {why}" if isinstance(d, dict)
                                 else f"{label} {why}")
        if not isinstance(d, dict) or set(d) != set(REWORDING_FIELDS) or not all(
                isinstance(d[k], str) and d[k].strip() for k in REWORDING_FIELDS):
            fail(f"must have exactly the fields {', '.join(REWORDING_FIELDS)}, each a non-empty string")
            continue
        carrier = d["carrier"]
        if d in at_base:
            spent = [e for e in pinned(known, carrier, d["to_text"], d["to_sha256"])
                     if e.get("reworded_approval") == d["approval"] and e.get("reworded_tc") == d["tc"]
                     and text_sha256(e.get("reworded_from") or "") == d["from_sha256"]]
            if len(spent) == 1:
                result.spent += 1
                if refused_identity(spent[0]) in current_ids:
                    result.provenance[refused_identity(spent[0])] = {k: spent[0][k] for k in REWORDED_FIELDS
                                                                     if k in spent[0]}
            else:
                fail("fails condition (j): it is in the bindings file at the base, so it can only be spent (its new "
                     "entry known at the base with the same words, approval, change record and old words), and it "
                     f"is not ({len(spent)} such entries). A declaration at the base accepts nothing")
            continue
        changed = [b for b in at_base if b.get("carrier") == carrier and (
            b.get("from_sha256") == d["from_sha256"] or b.get("to_sha256") == d["to_sha256"]
            or (b.get("from_text"), b.get("to_text")) == (d["from_text"], d["to_text"]))]
        if changed:
            fail("fails condition (j): it changes a declaration that is in the bindings file at the base (same carrier "
                 "and the same old or new entry); a declaration at the base is never edited, only spent or removed")
            continue
        problems = []
        olds = pinned(known, carrier, d["from_text"], d["from_sha256"])
        if len(olds) != 1:
            problems.append(f"fails condition (a): its from_sha256 and from_text pin {len(olds)} refused entries known "
                            f"at the base on {carrier}, not exactly one (a rewording replaces an entry that was already "
                            "on the list, named by its complete words)")
        elif refused_identity(olds[0]) in current_ids:
            problems.append("fails condition (b): the entry its from_sha256 names is still among the current refused "
                            "entries (a rewording replaces it; it is not kept beside the new one)")
        news = pinned(current, carrier, d["to_text"], d["to_sha256"])
        if d["from_sha256"] == d["to_sha256"]:
            problems.append("fails condition (c): its from_sha256 and to_sha256 are equal, so it declares no change")
        elif len(news) != 1:
            problems.append(f"fails condition (c): its to_sha256 and to_text pin {len(news)} current refused entries on "
                            f"{carrier}, not exactly one (the new entry's complete words must hash to to_sha256)")
        elif refused_identity(news[0]) in known_ids:
            problems.append("fails condition (c): the entry its to_sha256 names is already known at the base, so there "
                            "is nothing to declare")
        row = approvals.rows.get(d["approval"])
        if base_keys is False:
            base_keys = approval_keys_at(root, base)
        if base_keys is None:
            problems.append(f"fails condition (k): git cannot show {APPROVALS_PATH} at the base, so it cannot show that "
                            f"approval {d['approval']} is a new one")
        elif d["approval"] in base_keys:
            problems.append(f"fails condition (k): approval {d['approval']} is already in {APPROVALS_PATH} at the base; "
                            "an approval already on main licenses nothing further (a rewording needs a new approval of "
                            "his, recorded with a new change record)")
        elif row is not None and ledger_problem(row, ledger) and base_keys is not None:
            problems.append(f"fails condition (k): the new approval {d['approval']} is not tied to the ledger: "
                            f"{ledger_problem(row, ledger)}")
        if row is None:
            problems.append(f"fails condition (d): approval {d['approval']} is not a key in {APPROVALS_PATH}")
        elif not approval_cites(row, d["tc"]):
            problems.append(f"fails condition (d): approval {d['approval']}'s row in {APPROVALS_PATH} does not cite "
                            f"{d['tc']} in its tc field (its tc is {row.get('tc')!r})")
        records = change_record_files(root, d["tc"])
        if len(records) != 1:
            problems.append(f"fails condition (d): change record {d['tc']} is {len(records)} files "
                            f"{RECORD_FOLDERS['TC'][0]}/{d['tc']}-*.md, not exactly one")
        # (e), (g), (h) and (i) are judged whenever both entries are pinned, whatever (a) to (d) found, so that every
        # failing condition is named.
        if len(olds) == 1 and len(news) == 1 and d["from_sha256"] != d["to_sha256"]:
            old, new = olds[0], news[0]
            brought = sorted({reason_kind(r) for r in new.get("reasons", [])}
                             - {reason_kind(r) for r in old.get("reasons", [])})
            if brought:
                problems.append("fails condition (e): the new entry brings a kind of refusal reason the old one did "
                                f"not have ({'; '.join(brought)})")
            if old.get("kind") != new.get("kind") or old.get("section") != new.get("section"):
                problems.append(f"fails condition (g): the old entry is in section {old.get('section')!r} and the new "
                                f"one in {new.get('section')!r}; a rewording stays in the section of the line it "
                                "replaces")
            # (h) is judged only on exactly one change-record file; (d) names any other count.
            record_rel = records[0].relative_to(root).as_posix() if len(records) == 1 else None
            record_text = collapse(visible_text(records[0].read_text(encoding="utf-8"))) if record_rel else ""
            if record_rel:
                if touched is False:
                    touched = added_since(root, base) if base else None
                if touched is None:
                    problems.append(f"fails condition (h): git cannot list the files added since the base, so it "
                                    f"cannot show that {record_rel} was added there")
                elif record_rel not in touched:
                    problems.append(f"fails condition (h): {record_rel} is not added between the base and the tree "
                                    "being checked (the change record of this change is a new one this branch adds; "
                                    "one already at the base, even if modified here, licenses nothing further)")
                if d["approval"] not in text_keys(record_text):
                    problems.append(f"fails condition (h): {record_rel} does not contain the approval key "
                                    f"{d['approval']}")
                if not contains_words(record_text, new["text"]):
                    problems.append(f"fails condition (h): {record_rel} does not contain the new entry's complete "
                                    f"words, whitespace collapsed: \"{short(collapse(new['text']), 100)}\"")
            allowed = text_keys(old["text"]) | {d["approval"], d["tc"]} | text_keys(record_text)
            for key in sorted(text_keys(new["text"])):
                resolves = key in approvals.rows if key.startswith("W-") else change_record_exists(root, key)
                if not resolves:
                    problems.append(f"fails condition (i): the new entry cites {key}, which does not resolve")
                elif key not in allowed:
                    problems.append(f"fails condition (i): the new entry cites {key}, which is not the old entry's, "
                                    f"the declaration's approval or change record, or cited in "
                                    f"{record_rel or 'its change record'}")
        if problems:
            fail("; ".join(problems) + ". Only a rewording of a refused entry known at the base, declared against a "
                 "new approval and the new change record of this change, is accepted")
            continue
        active.append((index, d, olds[0], news[0]))
    for side in (2, 3):  # (f): each old entry, and each new entry, is used by at most one declaration
        uses: dict[tuple, list[int]] = {}
        for item in active:
            uses.setdefault(refused_identity(item[side]), []).append(item[0])
        for indexes in uses.values():
            if len(indexes) > 1:
                which = "old" if side == 2 else "new"
                for i in indexes:
                    result.errors.append(f"{REWORDING_PREFIX} {BINDINGS_PATH}: {REWORDINGS_KEY}[{i}] fails condition "
                                         f"(f): declarations {', '.join(map(str, indexes))} name the same {which} entry")
        active = [item for item in active if len(uses[refused_identity(item[side])]) == 1]
    for _, d, old, new in active:
        result.accepted.add(refused_identity(new))
        result.provenance[refused_identity(new)] = {"reworded_from": old["text"], "reworded_approval": d["approval"],
                                                     "reworded_tc": d["tc"]}
    return result


def refused_state(root: Path, history: History, refused: list) -> tuple[list[dict], str, Rewordings, list[dict]]:
    """The refused entries as written (with provenance), where the known set comes from, what the declarations settle,
    and the entries new since the base that no declaration accepts."""
    current = [refused_entry(e) for e in refused]
    known, how = known_refused(root, history)
    declarations = json.loads(read(BINDINGS_PATH, root)).get(REWORDINGS_KEY, [])
    carried = None
    if known is None and (root / REFUSED_PATH).is_file():
        carried = [json.loads(l) for l in (root / REFUSED_PATH).read_text(encoding="utf-8").splitlines() if l.strip()]
    rewordings = settle_rewordings(root, current, known, declarations, carried=carried, base=history.base)
    new = [e for e in new_refused(current, known) if refused_identity(e) not in rewordings.accepted]
    return current, how, rewordings, new


def refused_count_line(total: int, rewordings: Rewordings, new: list, how: str) -> str:
    known_count = total - len(rewordings.accepted) - len(new)
    return (f"refused entries: {total}; known at the base: {known_count}; reworded under a declaration: "
            f"{len(rewordings.accepted)}; new: {len(new)} (known set: {how})")


# ---------------------------------------------------------------- approved claims and their licence (tracker #219, #224)
#
# Will's principle, as the head's brief gives it: words in the approved documents change only under a NEW approval of
# his, recorded with a NEW change record; an approval and change record already on main license nothing further. After
# starscream's GR3 recheck (records/runs/20261113-stable-refs/review-219-GR3.md) the rule judges claims by what they
# are, not by their register id, and in both directions:
#
#   A claim is a pair: an approved row's statement (whitespace collapsed) and its approval key, and, for a row whose id
#   does not come from its words (a claim-map row, a candidate record C-, a hypothesis record H-), that id as well
#   (claim_element). Let B be the claims of every row approved in the register at the base, and H those of the register
#   being judged (as it is, and the rebuild).
#   (A) Every claim in H that is not in B needs a licence (licence_problem): its approval key is a key of
#       theory/APPROVALS.jsonl now and absent from it at the base; that approval's row names a ledger row (dec-...) of
#       research/history/decisions.jsonl in its input field whose quotes contain its verbatim, whitespace collapsed; its
#       tc field cites a change record theory/changes/<TC>-*.md ADDED since the base (tracked or staged); and that record,
#       whitespace collapsed, contains the claim's COMPLETE statement. There is no other exemption: a line that moved
#       keeps its claims; a line re-segmented, split, merged, re-bound or re-keyed makes new claims.
#   (C) Every claim in B that is not in H is accounted for (unretired_rows): a row holding it at the base is declared in
#       "retirements" (settle_retirements), or is the predecessor of a succession whose successor's claim is licensed
#       under (A), or keeps its id with a new claim licensed under (A) (a revision in place), or is rejected by a new
#       reject ruling of his.
#
# Words that sat on a line the builder refused (never approved) and enter an approved row are part of that row's complete
# statement, so (A) requires them quoted (GR3 finding 3). A claim-map row bound to other words, or a record given an
# approval, makes a new claim (GR3 finding 1). A fragment cut from an approved sentence is a new claim (finding 2).

UNLICENSED_PREFIX = "APPROVED WORDS WITHOUT A NEW APPROVAL:"
UNLICENSED_REMEDY = ("approved words changed or appeared without a new approval; record his approval and a change "
                     "record, or restore the words")
LEDGER_PATH = "research/history/decisions.jsonl"
LEDGER_ID = re.compile(r"\bdec-[0-9A-Za-z](?:[0-9A-Za-z-]*[0-9A-Za-z])?")
ID_HELD = frozenset({"claim-map", "conjecture", "hypothesis"})  # kinds whose id does not come from their words


def claim_element(row: dict) -> tuple[str, str, str | None]:
    """The claim an approved row makes: (its id when its kind's id does not come from its words, else ""; its statement,
    whitespace collapsed; its approval key)."""
    return (row.get("id") if row.get("kind") in ID_HELD else "", collapse(row.get("statement") or ""),
            (row.get("approval") or {}).get("key"))


def approved_elements(rows: list[dict]) -> dict:
    """{claim: [rows holding it]} over the approved rows of ``rows``."""
    out: dict = {}
    for row in rows:
        if row.get("status") == "approved":
            out.setdefault(claim_element(row), []).append(row)
    return out


def cited_records(row: dict | None) -> list[str]:
    cited = (row or {}).get("tc")
    return [cited] if isinstance(cited, str) else [c for c in cited if isinstance(c, str)] if isinstance(cited, list) \
        else []


def contains_words(text: str, words: str) -> bool:
    """True when ``text`` contains ``words``, both whitespace collapsed; ** and ` (Markdown emphasis and code marks)
    are dropped from both sides as well, so a record may quote a carrier's words with or without them."""
    words, text = collapse(words), collapse(text)
    return bool(words) and (words in text or collapse(strip_markup(words)) in collapse(strip_markup(text)))


HTML_COMMENT = re.compile(r"<!--.*?-->", re.S)


def visible_text(text: str) -> str:
    """tracker #219, GR4 finding 6: a change record's text as a reader sees it rendered: HTML comments removed. Fenced
    code blocks stay: they render, and records quote carrier lines in them."""
    return HTML_COMMENT.sub(" ", text)


def ledger_rows(read_text) -> dict | None:
    """The ledger research/history/decisions.jsonl as {id: row}, read with ``read_text``; None when it cannot be read."""
    text = read_text(LEDGER_PATH)
    if text is None:
        return None
    out = {}
    for line in text.splitlines():
        try:
            row = json.loads(line) if line.strip() else None
        except ValueError:
            continue
        if isinstance(row, dict) and isinstance(row.get("id"), str):
            out[row["id"]] = row
    return out


def strings_in(value):
    if isinstance(value, str):
        yield value
    elif isinstance(value, dict):
        for item in value.values():
            yield from strings_in(item)
    elif isinstance(value, list):
        for item in value:
            yield from strings_in(item)


def ledger_problem(row: dict, ledger: dict | None) -> str | None:
    """tracker #219, GR3 finding 6: None when the approvals row ``row`` is tied to the ledger (its input field names a
    ledger row whose quotes contain its verbatim, whitespace collapsed), else what is missing, in plain words."""
    if ledger is None:
        return f"{LEDGER_PATH} cannot be read, so the approval's tie to his words cannot be shown"
    named = unique(LEDGER_ID.findall(str(row.get("input") or "")))
    if not named:
        return (f"its row in {APPROVALS_PATH} names no ledger row ({LEDGER_PATH}, an id dec-...) in its input field, so "
                "nothing ties it to his words")
    known = [i for i in named if i in ledger]
    if not known:
        return f"the ledger rows its input field names ({', '.join(named)}) are not in {LEDGER_PATH}"
    verbatim = " ".join(quote_units(str(row.get("verbatim") or "")))
    quotes = [q for i in known for q in strings_in(ledger[i].get("quotes"))]
    if not verbatim or not any(whole_units(verbatim, q) for q in quotes):
        found = any(verbatim and verbatim in collapse(q) for q in quotes)
        return ((f"its verbatim occurs in a quote of the ledger rows its input field names ({', '.join(known)}), but "
                 "not as whole sentences or whole lines of it: a fragment that starts or ends inside a sentence, or is "
                 "shorter than one, ties nothing") if found else
                (f"its verbatim does not occur in the quotes of the ledger rows its input field names "
                 f"({', '.join(known)})"))
    return None


LIST_MARK = re.compile(r"^\s*(?:\d+[.)]|[-*•])\s+")
SENTENCE_END = re.compile(r"(?<=[.!?])\s+")


def quote_units(text: str) -> list[str]:
    """tracker #219, the head's decision on review-219-GR4 finding 5: the units a ledger tie is made of. A quote is split
    on line breaks, a leading list number or bullet ("1. ", "2) ", "- ", "* ", "• ") is dropped from each line, and each
    line is split after ".", "!" or "?" followed by whitespace (a line's end ends a sentence too); each unit is
    whitespace collapsed, and empty units are dropped. A quote with no such mark is one unit."""
    units = []
    for line in str(text).split("\n"):
        line = LIST_MARK.sub("", line)
        units += [collapse(part) for part in SENTENCE_END.split(line) if collapse(part)]
    return units


def whole_units(verbatim: str, quote: str) -> bool:
    """True when ``verbatim`` (already as quote_units joins it) is one or more whole units of ``quote``, in order and
    contiguous: never a part of a sentence or line, and never shorter than one."""
    units = quote_units(quote)
    return any(" ".join(units[i:j]) == verbatim for i in range(len(units)) for j in range(i + 1, len(units) + 1))


@dataclass
class Licences:
    """What licences are judged against: the register at the base (``base_rows``), the APPROVALS keys there
    (``base_keys``; None when git cannot show them), the APPROVALS rows now, the change records added since the base
    ({TC: (path, text)}; None when git cannot list them), the ledger now, and ``record_state(tc)``, which says why a
    change record is not among the added ones ("untracked", "at the base" or "missing")."""
    base_rows: list
    base_keys: set | None
    approval_rows: dict
    added_records: dict | None
    ledger: dict | None
    record_state: object = None

    def problem(self, key: str | None, statement: str) -> str | None:
        """licence_problem: None when a claim (``statement`` under ``key``) is licensed, else the missing condition."""
        return self.licence(key, lambda text: contains_words(text, statement),
                            "contains the claim's complete statement, whitespace collapsed")

    def ruling_problem(self, key: str | None, rid: str) -> str | None:
        """tracker #219, GR4 finding 1: None when a reject ruling ``key`` on ``rid`` is licensed as a new approval is
        under (A), its change record naming the row it rejects; else the missing condition."""
        return self.licence(key, lambda text: names_row(text, rid), f"names {rid}, the row it rejects")

    def licence(self, key: str | None, holds, what: str) -> str | None:
        """The licence of (A) for the approvals row ``key``: new since the base, tied to the ledger, citing a change record
        added since the base whose visible text (HTML comments removed: GR4 finding 6) satisfies ``holds``."""
        if self.base_keys is None:
            return f"git cannot show {APPROVALS_PATH} at the base, so it cannot show that {key} is a new approval"
        if key in self.base_keys:
            return (f"{key} is in {APPROVALS_PATH} at the base: an approval already on main licenses nothing further "
                    "(these words under this approval are a claim that was not approved at the base)")
        row = self.approval_rows.get(key)
        if row is None:
            return f"{key} is not a key in {APPROVALS_PATH}"
        tied = ledger_problem(row, self.ledger)
        if tied:
            return f"the new approval {key} is not tied to the ledger: {tied}"
        cited = cited_records(row)
        if self.added_records is None:
            return "git cannot list the change records added since the base"
        records = [(tc, *self.added_records[tc]) for tc in cited if tc in self.added_records]
        if not records:
            states = [(tc, self.record_state(tc) if self.record_state else "missing") for tc in cited]
            said = "; ".join(f"{tc}: " + {"untracked": "the change record exists but is not tracked: git add it",
                                          "at the base": "that change record is already at the base, and one already "
                                                         "on main licenses nothing further"}.get(
                state, f"no file theory/changes/{tc}-*.md") for tc, state in states)
            return (f"the new approval {key}'s row in {APPROVALS_PATH} cites no change record added since the base "
                    f"({said or 'its tc field cites none'})")
        if not any(holds(visible_text(text)) for _, _, text in records):
            return (f"no change record that {key} cites and that was added since the base "
                    f"({', '.join(tc for tc, _, _ in records)}) {what} (outside HTML comments)")
        return None


def new_claims(rows: list[dict], licences: Licences) -> list[tuple[dict, tuple, str | None]]:
    """(row, claim, problem or None) for each approved row of ``rows`` whose claim is not one at the base."""
    base = approved_elements(licences.base_rows)
    out = []
    for row in rows:
        if row.get("status") != "approved":
            continue
        element = claim_element(row)
        if element not in base:
            out.append((row, element, licences.problem(element[2], element[1])))
    return out


def row_place(row: dict) -> str:
    return "; ".join(f"{c.get('path')}" + (f" ({c.get('section')})" if c.get("section") else "")
                     for c in row.get("carriers") or []) or row.get("kind") or "no carrier"


def unlicensed_approved_rows(rows: list[dict], licences: Licences, where: str = "now") -> list[str]:
    """Rule (A) above, one line per approved row whose claim was not approved at the base and has no licence. Pure, so
    that it can be run over history as well as over the working tree."""
    tail = "" if where == "now" else f" ({where})"
    base_statements = [(r.get("id"), collapse(r.get("statement") or "")) for r in licences.base_rows
                       if r.get("status") == "approved"]
    out = []
    for row, (holder, statement, key), problem in new_claims(rows, licences):
        if problem is None:
            continue
        same = next((rid for rid, words in base_statements if words == statement), None)
        part = next((rid for rid, words in base_statements if statement and statement != words and statement in words),
                    None)
        if same:
            hint = (f" The same words are approved at the base as {same}, under another approval or on another row: "
                    "re-keying or re-binding them is a new claim.")
        elif part:
            hint = (f" The words are part of {part}'s approved statement at the base: cut out of it, joined to others or "
                    "re-bound, they are a new claim (to change one sentence of a paragraph, bind the whole paragraph "
                    "under the new approval and quote it whole in the change record).")
        else:
            hint = ""
        what = f"{row.get('id')}{tail}, {row_place(row)}"
        out.append(f"{UNLICENSED_PREFIX} {what}: these words under {key} were not approved at the base: "
                   f"\"{short(statement, 140)}\"{' (held by ' + holder + ')' if holder else ''}. Missing: {problem}."
                   f"{hint} {UNLICENSED_REMEDY}.")
    return out


def licences_in_tree(root: Path, history: History) -> Licences | None:
    """The Licences for the working tree, or None when git cannot say what the base holds."""
    if history.base is None or history.base_rows is None:
        return None
    base = history.base

    def read_now(path: str) -> str | None:
        file = root / path
        return file.read_text(encoding="utf-8") if file.is_file() else None
    added = added_since(root, base)
    tracked = tracked_files(root) or set()
    at_base = set((git_text(root, "ls-tree", "-r", "--name-only", base, "--", RECORD_FOLDERS["TC"][0]) or "").split())

    def record_state(tc: str) -> str:
        files = [p.relative_to(root).as_posix() for p in change_record_files(root, tc)]
        if any(f in at_base for f in files):
            return "at the base"
        if any(f not in tracked for f in files):
            return "untracked"
        return "missing"
    return Licences(history.base_rows, approval_keys_at(root, base), Approvals.load(root).rows,
                    added_change_records(added, read_now), ledger_rows(read_now), record_state)


def unlicensed_in_tree(root: Path, history: History, rows_now: list[dict], rows_rebuilt: list[dict] | None = None) \
        -> list[str]:
    """Rule (A) for the working tree: the register as it is (``rows_now``) and, when given and different, the rebuild
    (``rows_rebuilt``), each against the base; a line the rebuild repeats is said once."""
    licences = licences_in_tree(root, history)
    if licences is None:
        return []
    out = unlicensed_approved_rows(rows_now, licences)
    if rows_rebuilt is not None and rows_rebuilt != rows_now:
        said = set(out)
        out += [line for line in unlicensed_approved_rows(rows_rebuilt, licences, "in the rebuild")
                if line.replace(" (in the rebuild)", "", 1) not in said]
    return out


# ---------------------------------------------------------------- approved rows that leave (tracker #224, part A)
#
# Will's direction of 2026-11-14 (ledger research/history/decisions.jsonl, dec-20261114-b7231f99-msg-9637: "we need the
# whole repo to be on the same page and not regressive and entropic"). The rule on new approved rows (above) judged
# words that appear; nothing judged words that leave. Before this, a whole approved paragraph could be deleted from a
# carrier and `make pins` retired its row as "no longer present", and `check` passed (tracker #219's report; plant P1 in
# records/runs/20261113-stable-refs/RESULTS.md, "Tracker #224"). Now, in plain `check`, `build` and `check --statements`:
#
#   A row that is approved in the register at the base and is not approved now or in the rebuild (retired, unapproved,
#   rejected, or gone) fails, unless
#   (1) a succession (claim_successions) names it as the predecessor and its successor is a row not in the register at
#       the base, which the rule on new approved rows then judges against it; or
#   (2) it is declared in the "retirements" list of theory/claims-bindings.json, {id, ruling, tc, moved_to, reason},
#       and the declaration holds conditions (a) to (h) of settle_retirements: the ruling is an APPROVALS key now (it
#       may predate the base), the change record is a file ADDED since the base that names the row's id, the moved_to
#       file is tracked or staged, lies under a folder named "history" and holds the row's complete statement as it
#       stood at the base, the reason is not empty, the id is declared once, and the rebuild holds the row only as
#       retired (its words, binding or record are gone; a declaration never retires a row the carriers still give);
#   (3) it is rejected by a session ruling (rules_on its id, ruling "reject") whose key is absent from APPROVALS at the
#       base: his new ruling is itself what ended it, and the row keeps its words in the register.
#   A declaration already in the bindings file at the base, field for field, is spent: its row is retired at the base
#   with the declaration's fields, and it is judged no further (a declaration at the base whose row is not so is an
#   error, as is one changed since the base).
#
# `build` writes a declared row as retired: every field the row had at the base, its status "retired", a note in the
# builder's archived form ("archived by TC-0xx (Will, <date>, W-0xx); its words are kept in <path>; the id stays
# reserved"), and the declaration as retirement_ruling, retirement_tc, retirement_moved_to and retirement_reason (named
# as the succession fields are: successor_id, successor_approval, succession_reason). From then on it is a row retired
# in a committed register and the history rules hold it: it stays retired with all its fields.

RETIREMENTS_KEY = "retirements"
RETIREMENT_FIELDS = ("id", "ruling", "tc", "moved_to", "reason")
RETIRED_BY = (("ruling", "retirement_ruling"), ("tc", "retirement_tc"), ("moved_to", "retirement_moved_to"),
              ("reason", "retirement_reason"))
RETIREMENT_PREFIX = "RETIREMENT DECLARATION REFUSED:"
UNRETIRED_PREFIX = "APPROVED ROW LEFT WITHOUT A DECLARED RETIREMENT:"
UNRETIRED_REMEDY = "say which ruling ended it and where its words are kept, or restore the line"
HISTORY_FOLDER = "history"
QUOTE_MARK = re.compile(r"^\s*>\s?")


def kept_words(text: str) -> str:
    """A history file's words as condition (e) reads them: whitespace collapsed, a blockquote marker at the start of a
    line dropped (a row's statement drops them: clean_statement)."""
    return collapse("\n".join(QUOTE_MARK.sub("", line) for line in text.split("\n")))


def names_row(text: str, rid: str) -> bool:
    """True when ``text`` names the register id ``rid`` as a word of its own ("CL-175", not "CL-1750")."""
    return re.search(rf"(?<![\w-]){re.escape(rid)}(?![\w-])", text) is not None


def retirements_at(root: Path, rev: str | None) -> list:
    """The retirements list in theory/claims-bindings.json as committed at ``rev`` ([] when there is none)."""
    text = git_text(root, "show", f"{rev}:{BINDINGS_PATH}") if rev else None
    try:
        found = json.loads(text).get(RETIREMENTS_KEY, []) if text else []
    except (ValueError, AttributeError):
        return []
    return found if isinstance(found, list) else []


def retired_row(base_row: dict, declaration: dict, approval_rows: dict) -> dict:
    """The register row `build` writes for a declared retirement: the row as it stood at the base, retired, with the
    archived note and the declaration's fields."""
    row = dict(base_row)
    row["status"] = "retired"
    date = (approval_rows.get(declaration["ruling"]) or {}).get("date")
    when = f"Will, {date[:10]}, " if isinstance(date, str) and date else ""
    # tracker #219, GR4 finding 4: the note says what the check confirmed, not that he ended the row: which ruling
    # ended it is the declaration's statement, for its change record and review.
    named = f"{declaration['ruling']} ({when.rstrip(', ')})" if when else declaration["ruling"]
    archived = (f"retired by declaration in {declaration['tc']}, which names {named} as the ruling that ended it; its "
                f"words are kept in {declaration['moved_to']}; the id stays reserved")
    row["note"] = f"{base_row['note']} {archived}" if isinstance(base_row.get("note"), str) and base_row["note"] \
        else archived
    for name, column in RETIRED_BY:
        row[column] = declaration[name]
    return row


@dataclass
class Retirements:
    """What the declarations settle: ``accepted`` maps a row id to its declaration (added since the base and valid);
    ``declared`` holds every id a declaration names, valid or not; ``spent`` counts declarations at the base whose row
    is retired there with their fields; ``errors`` names each declaration that fails a condition, and which."""
    accepted: dict = field(default_factory=dict)
    declared: set = field(default_factory=set)
    spent: int = 0
    errors: list = field(default_factory=list)


def settle_retirements(declarations, at_base: list, base_rows: list[dict], rebuilt: list[dict], approval_rows: dict,
                       added: set[str] | None, read_now, tracked: set[str] | None) -> Retirements:
    """Check each declaration in ``retirements`` against the register at the base (``base_rows``), the declarations
    there (``at_base``), the rebuild before any declaration is written into it (``rebuilt``), the APPROVALS rows now, the
    paths added since the base (``added``, added_since), the tracked and staged paths (``tracked``) and ``read_now``
    (a path's text in the tree being checked, or None). Pure, so that it can be run over history too.

    A declaration in the bindings file at the base, field for field, is spent when the register at the base holds its
    row retired with retirement_ruling, retirement_tc, retirement_moved_to and retirement_reason equal to its fields;
    otherwise it is an error (h). One that differs from a declaration at the base with the same id is an error (h).

    A declaration added since the base is accepted only when all hold:
    (a) it has exactly the fields id, ruling, tc, moved_to and reason, each a string that is not blank;
    (b) its id is a row approved in the register at the base;
    (c) its ruling is a key of theory/APPROVALS.jsonl now (a ruling that ended the row may predate the base);
    (d) exactly one file theory/changes/<tc>-*.md is ADDED between the base and the tree (not merely modified: one at
        the base licenses nothing further), and its text names the row's id;
    (e) moved_to is a relative path inside the tree, tracked or staged, with a folder named "history" above it, and its
        text (whitespace collapsed, blockquote markers dropped) contains the row's complete statement as it stood at the
        base, whitespace collapsed: the words are kept, not lost;
    (f) no other declaration names the same id;
    (g) the rebuild holds the row only as retired, and with no successor: its words, binding or record are gone from
        what the register is built from (a declaration never retires a row the carriers still give), and a succession
        and a declaration never name the same row."""
    result = Retirements()
    if not isinstance(declarations, list):
        result.errors.append(f"{RETIREMENT_PREFIX} {BINDINGS_PATH}: {RETIREMENTS_KEY} is not a list")
        return result
    base = {r.get("id"): r for r in base_rows}
    now = {r.get("id"): r for r in rebuilt}
    at_base = [d for d in at_base if isinstance(d, dict)]
    ids = [d.get("id") for d in declarations if isinstance(d, dict)]
    candidates: list[tuple[int, dict]] = []
    for index, d in enumerate(declarations):
        rid = d.get("id") if isinstance(d, dict) else None
        label = f"{RETIREMENT_PREFIX} {BINDINGS_PATH}: {RETIREMENTS_KEY}[{index}] ({rid})"
        if isinstance(rid, str):
            result.declared.add(rid)

        def fail(why: str) -> None:
            result.errors.append(f"{label} {why}")
        if not isinstance(d, dict) or set(d) != set(RETIREMENT_FIELDS) or not all(
                isinstance(d[k], str) and d[k].strip() for k in RETIREMENT_FIELDS):
            fail(f"fails condition (a): it must have exactly the fields {', '.join(RETIREMENT_FIELDS)}, each a string "
                 "that is not blank (the reason says in plain words why the row left)")
            continue
        if d in at_base:
            old = base.get(rid) or {}
            if old.get("status") == "retired" and all(old.get(column) == d[name] for name, column in RETIRED_BY):
                result.spent += 1
            else:
                fail("fails condition (h): it is in the bindings file at the base, so it can only be spent (its row "
                     "retired at the base with this ruling, change record, file and reason), and it is not. A "
                     "declaration at the base retires nothing")
            continue
        if any(b.get("id") == rid for b in at_base):
            fail("fails condition (h): it changes a declaration that is in the bindings file at the base with the same "
                 "id; a declaration at the base is never edited, only spent or removed")
            continue
        problems = []
        old = base.get(rid)
        if old is None or old.get("status") != "approved":
            problems.append(f"fails condition (b): {rid} is {'not in the register' if old is None else old.get('status')}"
                            " at the base; only a row approved at the base is retired by a declaration")
        if d["ruling"] not in approval_rows:
            problems.append(f"fails condition (c): ruling {d['ruling']} is not a key in {APPROVALS_PATH}")
        if added is None:
            problems.append("fails condition (d): git cannot list the files added since the base, so it cannot show "
                            f"that the change record {d['tc']} is a new one")
        else:
            records = sorted(p for p in added if (m := TC_RECORD_FILE.match(p)) and m.group(1) == d["tc"])
            if len(records) != 1:
                problems.append(f"fails condition (d): {len(records)} files {RECORD_FOLDERS['TC'][0]}/{d['tc']}-*.md are "
                                "added between the base and the tree, not exactly one (the change record of this "
                                "retirement is a new one this branch adds; one already at the base, even if modified "
                                "here, licenses nothing further)")
            elif not names_row(visible_text(read_now(records[0]) or ""), rid):
                problems.append(f"fails condition (d): {records[0]} does not name {rid}")
        path = d["moved_to"]
        parts = Path(path).parts
        if Path(path).is_absolute() or ".." in parts or "\\" in path:
            problems.append(f"fails condition (e): moved_to {path!r} is not a relative path inside the tree")
        else:
            if HISTORY_FOLDER not in parts[:-1]:
                problems.append(f"fails condition (e): moved_to {path} does not lie under a folder named "
                                f"{HISTORY_FOLDER!r}")
            if tracked is None:
                problems.append(f"fails condition (e): git cannot list the tracked files, so it cannot show that "
                                f"{path} is tracked")
            elif path not in tracked:
                problems.append(f"fails condition (e): {path} is not tracked or staged (`git add` it); an untracked "
                                "file is never read")
            text = read_now(path)
            if text is None:
                problems.append(f"fails condition (e): {path} cannot be read")
            elif old is not None and collapse(old.get("statement") or "") not in kept_words(text):
                problems.append(f"fails condition (e): {path} does not contain {rid}'s complete statement as it stood "
                                f"at the base, whitespace collapsed: \"{short(collapse(old.get('statement') or ''), 120)}\"")
        if ids.count(rid) > 1:
            problems.append(f"fails condition (f): {rid} is declared {ids.count(rid)} times")
        row = now.get(rid)
        if row is not None and row.get("status") != "retired":
            problems.append(f"fails condition (g): the rebuild still holds {rid} as {row.get('status')} (its words, "
                            "binding or record are still there); a declaration retires only a row that has left what "
                            "the register is built from")
        elif row is not None and row.get("successor_id"):
            problems.append(f"fails condition (g): a succession names {rid} as its predecessor (successor "
                            f"{row['successor_id']}); declare one or the other")
        if problems:
            fail("; ".join(problems) + ". Only a row approved at the base, whose words are kept under a history folder "
                 "and whose retirement a new change record names, is retired by a declaration")
            continue
        candidates.append((index, d))
    result.accepted = {d["id"]: d for _, d in candidates}
    return result


def unretired_rows(rows: list[dict], licences: Licences, retirements: Retirements, where: str = "now") -> list[str]:
    """Rule (C): one line per claim approved at the base that ``rows`` no longer holds and nothing accounts for. Pure,
    so that it can be run over history as well as over the working tree."""
    base_rows = licences.base_rows
    held = approved_elements(rows)
    licensed = {element for _, element, problem in new_claims(rows, licences) if problem is None}
    now = {r.get("id"): r for r in rows}
    base_ids = {r.get("id") for r in base_rows}
    tail = "" if where == "now" else f" {where}"

    def accounted(old: dict) -> bool:
        rid = old.get("id")
        new = now.get(rid) or {}
        status, successor, ruling = new.get("status"), new.get("successor_id"), new.get("ruling") or {}
        if rid in retirements.accepted:
            return True
        if status == "retired" and successor and successor not in base_ids:
            follower = now.get(successor) or {}
            return follower.get("status") == "approved" and claim_element(follower) in licensed
        if status == "approved":
            return claim_element(new) in licensed  # a revision in place, licensed under (A)
        rules_on = (licences.approval_rows.get(ruling.get("key")) or {}).get("rules_on") or {}
        # tracker #219, GR4 finding 1: a reject ruling accounts for the claim only with (A)'s licence (new key, ledger
        # tie, a change record added since the base that names the row).
        return (status == "rejected" and rules_on.get("id") == rid and rules_on.get("ruling") == "reject"
                and licences.ruling_problem(ruling.get("key"), rid) is None)

    def why(old: dict) -> str:
        new = now.get(old.get("id"))
        if new is None:
            return "is gone"
        status, successor = new.get("status"), new.get("successor_id")
        if status == "retired" and successor and successor in base_ids:
            return (f"is retired with the successor {successor}, a row already in the register at the base (a "
                    "succession to a row that was already there retires these words without a new approval)")
        if status == "retired" and successor:
            return (f"is retired with the successor {successor}, whose words have no licence (see the "
                    f"{UNLICENSED_PREFIX} line naming it)")
        if status == "approved":
            return ("now holds other words or another approval, and that claim has no licence (see the "
                    f"{UNLICENSED_PREFIX} line naming it)")
        if status == "rejected":
            key = (new.get("ruling") or {}).get("key")
            return (f"is rejected by {key}, which has no licence: "
                    f"{licences.ruling_problem(key, old.get('id')) or 'it is not a reject ruling on this row'}")
        return f"is {status}"
    out = []
    for element, holders in approved_elements(base_rows).items():
        if element in held or any(accounted(old) for old in holders):
            continue
        old = holders[0]
        rid = old.get("id")
        refused = (f" (its declaration in {RETIREMENTS_KEY} is refused: see the {RETIREMENT_PREFIX} line naming it)"
                   if rid in retirements.declared else "")
        out.append(f"{UNRETIRED_PREFIX} {rid}{tail}, {row_place(old)}: \"{short(element[1], 140)}\" is approved at the "
                   f"base under {element[2]} and {why(old)}{tail}{refused}: {UNRETIRED_REMEDY} (declare it in "
                   f"{RETIREMENTS_KEY} in {BINDINGS_PATH}: id, ruling, tc, moved_to, reason; or name it as the "
                   "predecessor of a new, licensed row in claim_successions).")
    return out


APPROVAL_CHANGED_PREFIX = "APPROVAL CHANGED SINCE THE BASE:"


def changed_approval_rows(base_text: str | None, now_text: str) -> list[str]:
    """tracker #219, GR4 finding 2: every row of theory/APPROVALS.jsonl at the base must be in the file now, unchanged
    field for field (compared as parsed JSON, so key order and spacing do not matter). An approval's words, scope,
    source, input or rules_on are what every claim under its key rests on; a correction is a new row (as W-054-tc
    is), never an edit. One line per base row that is changed or gone. Pure, so the history run can use it."""
    if base_text is None:
        return [f"{APPROVAL_CHANGED_PREFIX} git cannot show {APPROVALS_PATH} at the base, so it cannot show that its rows "
                "are unchanged"]

    def parsed(text: str) -> list[dict]:
        out = []
        for line in text.splitlines():
            try:
                row = json.loads(line) if line.strip() else None
            except ValueError:
                row = {"unparseable line": line}
            if row is not None:
                out.append(row)
        return out
    now = parsed(now_text)
    remaining = [json.dumps(r, sort_keys=True, ensure_ascii=False) for r in now]
    by_key: dict = {}
    for row in now:
        by_key.setdefault(row.get("key") if isinstance(row, dict) else None, []).append(row)
    out = []
    for row in parsed(base_text):
        canonical = json.dumps(row, sort_keys=True, ensure_ascii=False)
        if canonical in remaining:
            remaining.remove(canonical)
            continue
        key = row.get("key") if isinstance(row, dict) else None
        others = by_key.get(key) or []
        if others:
            fields = sorted({name for other in others for name in set(row) | set(other)
                             if row.get(name) != other.get(name)})
            out.append(f"{APPROVAL_CHANGED_PREFIX} {key}'s row in {APPROVALS_PATH} differs from the base in "
                       f"{', '.join(fields)}: a row at the base is never edited; record a correction as a new row "
                       f"(as W-054-tc corrects W-054), or restore it (`git checkout <base> -- {APPROVALS_PATH}` and "
                       "re-add the new rows).")
        else:
            out.append(f"{APPROVAL_CHANGED_PREFIX} {key}'s row in {APPROVALS_PATH} at the base is gone: a row at the base "
                       "is never removed.")
    return out


def changed_approvals_in_tree(root: Path, history: History) -> list[str]:
    if history.base is None:
        return []
    now = (root / APPROVALS_PATH).read_text(encoding="utf-8") if (root / APPROVALS_PATH).is_file() else ""
    return changed_approval_rows(git_text(root, "show", f"{history.base}:{APPROVALS_PATH}"), now)


def retirement_state(root: Path, history: History, rows: list[dict]) -> tuple[list[dict], Retirements]:
    """Settle the declarations against the rebuild ``rows`` and write the accepted ones into it (retired_row). When git
    cannot say what the base holds, nothing is settled (`check` and `build` stop before this: fail_closed)."""
    if history.base is None or history.base_rows is None:
        return rows, Retirements()

    def read_now(path: str) -> str | None:
        file = root / path
        return file.read_text(encoding="utf-8") if file.is_file() else None
    approval_rows = Approvals.load(root).rows
    declarations = json.loads(read(BINDINGS_PATH, root)).get(RETIREMENTS_KEY, [])
    result = settle_retirements(declarations, retirements_at(root, history.base), history.base_rows, rows,
                                approval_rows, added_since(root, history.base), read_now, tracked_files(root))
    if result.accepted:
        base = {r.get("id"): r for r in history.base_rows}
        present = {r.get("id") for r in rows}
        rows = [retired_row(base[r["id"]], result.accepted[r["id"]], approval_rows) if r.get("id") in result.accepted
                else r for r in rows]
        rows += [retired_row(base[rid], d, approval_rows) for rid, d in result.accepted.items() if rid not in present]
        rows = sorted(rows, key=sort_key)
    return rows, result


def unretired_in_tree(root: Path, history: History, retirements: Retirements, rows_now: list[dict],
                      rows_rebuilt: list[dict] | None = None) -> list[str]:
    """Rule (C) for the working tree: the register as it is and, when given and different, the rebuild (with the
    declarations written into it), each against the base; a line the rebuild repeats is said once."""
    licences = licences_in_tree(root, history)
    if licences is None:
        return []
    out = unretired_rows(rows_now, licences, retirements)
    if rows_rebuilt is not None and rows_rebuilt != rows_now:
        said = set(out)
        out += [line for line in unretired_rows(rows_rebuilt, licences, retirements, "in the rebuild")
                if line.replace(" in the rebuild", "") not in said]
    return out


RULED_RETIREMENT_PREFIX = "RETIRED UNDER A DECLARATION, WITH ITS OWN RULING:"


def ruled_retirement_lines(retirements: Retirements, base_rows: list[dict], approval_rows: dict) -> list[str]:
    """tracker #224 (review of part B, note N3): one line per accepted retirement whose row carried a per-claim ruling of
    his at the base (a session ruling, rules_on its id). The row keeps that ruling in the register as it stood (its
    approval: key, words, basis), beside the retirement's ruling, tc, moved_to and reason; `build` says so, row by row,
    so the ruling is never set aside silently."""
    base = {r.get("id"): r for r in base_rows}
    out = []
    for rid, d in sorted(retirements.accepted.items()):
        rulings = sorted(k for k, a in approval_rows.items() if ((a.get("rules_on") or {}).get("id")) == rid)
        approval = (base.get(rid) or {}).get("approval") or {}
        # A ruling of his on this claim is a session ruling on its id, or the W- key the row is approved under (a
        # cited ruling, as W-015 on CL-205), not a section approval (S-keys, INTERIOR).
        if str(approval.get("key") or "").startswith("W-") and approval.get("key") not in rulings:
            rulings.append(approval["key"])
        if not rulings:
            continue
        how = "; ".join(f"{k} ({(approval_rows.get(k, {}).get('rules_on') or {}).get('ruling') or 'cited ruling'})"
                        for k in rulings)
        out.append(f"{RULED_RETIREMENT_PREFIX} {rid} was ruled on by {how}, and is approved at the base under "
                   f"{approval.get('key')} ({approval.get('basis')}); it is retired under {d['ruling']} by {d['tc']}, "
                   f"its words kept in {d['moved_to']}. The register keeps its approval, with that ruling's key and "
                   "words, beside the retirement's fields.")
    return out


def retirement_count_line(retirements: Retirements, unretired: list) -> str:
    return (f"approved claims left since the base without a declared retirement: {len(unretired)}; retirements declared "
            f"since the base and accepted: {len(retirements.accepted)}; spent (at the base): {retirements.spent}")


# ---------------------------------------------------------------- approvals


# The fields every approval row has; build reads each of them (tracker #219, GR3 finding 6).
APPROVAL_REQUIRED = ("key", "order", "date", "source", "verbatim")


@dataclass
class Approvals:
    rows: dict

    @classmethod
    def load(cls, root: Path) -> "Approvals":
        rows = {}
        for number, line in enumerate(read(APPROVALS_PATH, root).splitlines(), 1):
            if not line.strip():
                continue
            # tracker #219, GR3 finding 6: a malformed row is a plain error, not a traceback.
            try:
                row = json.loads(line)
            except ValueError as problem:
                raise SystemExit(f"{APPROVALS_PATH}: line {number} is not JSON ({problem})") from None
            missing = [name for name in APPROVAL_REQUIRED if not isinstance(row, dict) or name not in row]
            if missing or not isinstance(row.get("key"), str) or not isinstance(row.get("verbatim"), (str, type(None))):
                raise SystemExit(f"{APPROVALS_PATH}: line {number} is not an approval row: it needs the fields "
                                 f"{', '.join(APPROVAL_REQUIRED)} (key a string; verbatim a string, or null on a "
                                 "correction row)"
                                 + (f"; missing {', '.join(missing)}" if missing else ""))
            rows[row["key"]] = row
        return cls(rows)

    def order(self, key: str) -> tuple:
        row = self.rows[key]
        return (row["order"], key)

    def latest(self, keys):
        known = [k for k in keys if k in self.rows]
        return max(known, key=self.order) if known else None

    def quote(self, key: str, statement: str) -> tuple[str, str]:
        verbatim = self.rows[key]["verbatim"]
        flat = collapse(verbatim)
        stmt = collapse(strip_markup(statement))
        if len(stmt) > 20 and stmt in flat:
            return stmt, "statement-in-approval"
        lines = [l.strip().lstrip("-").strip() for l in verbatim.splitlines() if l.strip()]
        for line in lines:
            if re.search(r"approv|accurate|correct|ruled|belongs in the theory|\byes\b|\byep\b|\bindeed\b", line, re.I):
                return first_sentence(line), "approval-sentence"
        return first_sentence(lines[0] if lines else verbatim), "opening"


def strip_markup(text: str) -> str:
    return text.replace("**", "").replace("`", "")


def first_sentence(line: str) -> str:
    match = re.search(r"^(.+?[.!?])(\s|$)", line)
    return collapse(match.group(1) if match else line)


def build_approvals(rulings_path: Path, root: Path, keys: set[str]) -> list[dict]:
    """Snapshot verbatim Will answers for the cited S-keys (local, private record)."""
    source_map = json.loads(read(SOURCE_MAP_PATH, root))
    by_id = {r["id"]: r for r in source_map["rulings"]}
    rulings = {}
    for line in rulings_path.read_text(encoding="utf-8").splitlines():
        if line.strip():
            record = json.loads(line)
            rulings[record["ruling_id"]] = record
    rows = []
    for key in sorted(keys, key=lambda k: int(k[1:])):
        if key not in by_id or key not in rulings:
            raise SystemExit(f"approval {key} missing from SOURCE-MAP or the ruling record")
        mapped = by_id[key]
        rows.append(
            {
                "key": key,
                "order": int(key[1:]),
                "date": mapped.get("time"),
                "topic": mapped.get("topic"),
                "source": mapped.get("source"),
                "binding": f"{SOURCE_MAP_PATH} rulings[{key}]",
                "verbatim": rulings[key]["answer_verbatim"],
            }
        )
    interior = source_map["interior"]
    register = json.loads(read(SOURCE_AUDIT_PATH, root))
    quotes = {}
    for finding in register["findings"]:
        for evidence in finding.get("evidence", []):
            for source in evidence.get("source_ids", []):
                quotes[source.rsplit("/", 1)[-1]] = evidence["quote"]
    for key, uid, topic in (
        ("INTERIOR", interior["adoption"], "interior result adopted into the theory"),
        ("INTERIOR-SCOPE", interior["scope_approval"], "scope assent for the interior adoption"),
    ):
        rows.append(
            {
                "key": key,
                "order": 1000 if key == "INTERIOR" else 999,
                "date": "2026-10-12",
                "topic": topic,
                "source": {"platform": "Claude research", "session": interior["session"], "message_uid": uid},
                "binding": f"{SOURCE_MAP_PATH} interior; {SOURCE_AUDIT_PATH} F06",
                "verbatim": quotes[uid],
            }
        )
    return rows


# ---------------------------------------------------------------- carriers


@dataclass
class Block:
    path: str
    section: str
    start: int
    end: int
    text: str
    keys: list = field(default_factory=list)
    # tracker #211 (P3): position among the tagged segments of its paragraph (split_at_tags), and what the guard
    # needs to know about the paragraph: an untagged tail, the W- ids that tail cites, an unresolved trailing tag.
    segment: int = 1
    segments: int = 1
    untagged_tail: bool = False
    tail_refs: list = field(default_factory=list)
    unresolved: list = field(default_factory=list)


def split_at_tags(block: Block) -> list[Block]:
    """tracker #211 (P3): split a carrier paragraph after each ruling tag that has text after it.

    The carriers keep Will's approved words in place and add later sentences after them, each closed by its own
    ruling tag ("... reserved for A. [S49] A cell is never level with A ... [W-020]"). Each segment is registered
    under the keys of its own tag, so the approved words bind to their row again and the later sentence is
    registered under its ruling. Text after the last tag, with no tag of its own, is an untagged tail: the guard
    refuses it, and lists the W- ids it cites against the segments before it (refuse_noted).
    """
    text = block.text
    cuts = [m.end() for m in INLINE_TAG.finditer(text) if text[m.end():].strip()]
    if not cuts:
        return [block]
    pieces: list[Block] = []
    cursor = 0
    for cut in cuts + [len(text)]:
        raw = text[cursor:cut]
        offset = cursor + len(raw) - len(raw.lstrip())
        cursor = cut
        piece = raw.strip()
        if not piece:
            continue
        first = block.start + text[:offset].count("\n")
        last = block.start + text[:offset + len(piece)].count("\n")
        pieces.append(Block(block.path, block.section, first, last, piece, cited_keys(piece)))
    tail = pieces[-1]
    if not KEY_BRACKET.search(tail.text):
        # Keys a following key-only line gave the whole paragraph belong to its untagged text.
        inherited = [k for k in block.keys if k not in cited_keys(text)]
        tail.keys = unique(tail.keys + inherited)
        tail.untagged_tail = True
        refs = unique(NOTE_APPROVAL_TAG.findall(tail.text))
        for piece in pieces[:-1]:
            piece.tail_refs = refs
    for number, piece in enumerate(pieces, 1):
        piece.segment, piece.segments = number, len(pieces)
    return pieces


def unresolved_tag(text: str) -> list[str]:
    """tracker #211 (P3): a trailing W- bracket that names no canonical W-NNN key (a placeholder), as written."""
    if KEY_BRACKET.search(text):
        return []
    match = TAG_LIKE_END.search(text)
    return [f"[{match.group(1)}]"] if match else []


def cp_blocks(text: str) -> list[Block]:
    """Split CURRENT-POSITION.md into statement blocks with their cited keys."""
    lines = text.splitlines()
    raw: list[Block] = []
    section = None
    current: list[tuple[int, str]] = []

    def flush():
        nonlocal current
        if current and section is not None:
            body = "\n".join(l for _, l in current)
            raw.append(Block(CP_PATH, section, current[0][0], current[-1][0], body))
        current = []

    for number, line in enumerate(lines, 1):
        if line.startswith("## ") or line.startswith("### "):
            flush()
            section = line.lstrip("#").strip()
            raw.append(Block(CP_PATH, section, number, number, "", ["<heading>"]))
            continue
        if not line.strip():
            flush()
            continue
        current.append((number, line))
    flush()

    blocks: list[Block] = []
    pending: list[Block] = []
    for block in raw:
        if block.keys == ["<heading>"]:
            pending = []
            continue
        body = block.text.strip()
        if body.startswith("**Publication status:**"):
            continue
        heading = BOLD_HEADING.match(body)
        if heading and not heading.group(1).rstrip().endswith("."):
            pending = []
            continue
        only_keys = re.fullmatch(r"\[[^\[\]]+\]", body)
        if only_keys:
            keys = cited_keys(body)
            for item in pending:
                item.keys = unique(item.keys + keys)
            pending = []
            continue
        blocks.append(block)
        bracket = KEY_BRACKET.search(body)
        block.keys = cited_keys(body)
        if bracket:
            pending = []
        else:
            pending.append(block)

    merged: list[Block] = []
    for block in blocks:
        if merged and merged[-1].text.rstrip().endswith(":") and merged[-1].section == block.section:
            prev = merged[-1]
            prev.text = prev.text + "\n" + block.text
            prev.end = block.end
            prev.keys = unique(prev.keys + block.keys)
        else:
            merged.append(block)
    segments = [piece for block in merged for piece in split_at_tags(block)]
    for block in segments:
        block.unresolved = unresolved_tag(block.text)
        block.text = clean_statement(block.text)
    return segments


def cp_bound_blocks(text: str, bindings: list[dict], approvals: Approvals) -> tuple[list[tuple[Block, str | None]], list[str]]:
    """Split exact scoped approval spans; leave all other text under its usual binding.

    Bind against cleaned carrier blocks, without whitespace/fuzzy matching. A stale,
    ambiguous or overlapping span must stop generation, not inherit section approval.
    """
    blocks = cp_blocks(text)
    spans: dict[int, list[tuple[int, int, str]]] = {}
    errors = []
    for index, binding in enumerate(bindings):
        label = f"{BINDINGS_PATH}: cp_span_approvals[{index}]"
        section, span, approval = (binding.get(k) for k in ("section", "text", "approval"))
        if not (isinstance(section, str) and section.strip()
                and isinstance(span, str) and span.strip()
                and isinstance(approval, str) and approval.strip()):
            errors.append(f"{label}: section, text and approval must be nonempty strings")
            continue
        if approval not in approvals.rows:
            errors.append(f"{label}: unknown explicit approval {approval}")
            continue
        matches = [(i, match.start(), match.end())
                   for i, block in enumerate(blocks) if block.section == section
                   for match in re.finditer(re.escape(span), block.text)]
        if len(matches) != 1:
            errors.append(f"{label}: exact span matched {len(matches)} times in {CP_PATH} "
                          f"section {section!r}; expected exactly 1: {span!r}")
            continue
        i, start, end = matches[0]
        if any(start < b and end > a for a, b, _ in spans.get(i, [])):
            errors.append(f"{label}: overlaps another approval span at {CP_PATH}:{blocks[i].start}")
            continue
        spans.setdefault(i, []).append((start, end, approval))
    if errors:
        return [], errors

    result = []
    for i, block in enumerate(blocks):
        if i not in spans:
            result.append((block, None))
            continue
        cursor = 0
        pieces = []
        for start, end, approval in sorted(spans[i]):
            pieces.extend([(cursor, start, None), (start, end, approval)])
            cursor = end
        pieces.append((cursor, len(block.text), None))
        for start, end, approval in pieces:
            fragment = block.text[start:end]
            if not fragment.strip():
                continue
            start += len(fragment) - len(fragment.lstrip())
            end -= len(fragment) - len(fragment.rstrip())
            first = block.start + block.text[:start].count("\n")
            last = block.start + block.text[:end].count("\n")
            result.append((Block(block.path, block.section, first, last,
                                 block.text[start:end], list(block.keys), block.segment, block.segments,
                                 block.untagged_tail, list(block.tail_refs), list(block.unresolved)), approval))
    return result, []


def cited_keys(text: str) -> list[str]:
    keys = expand(S_KEY, text, "S")
    bracket = re.findall(r"\[([^\[\]]+)\]", text)
    for part in bracket:
        keys += expand(C_KEY, part, "C", 2) + expand(M_KEY, part, "M") + expand(W_KEY, part, "W-", 3)
    return unique(keys)


def clean_statement(text: str) -> str:
    out = []
    for line in text.splitlines():
        line = line.rstrip()
        if line.startswith("> ") or line == ">":
            line = line[2:] if line.startswith("> ") else ""
        out.append(line)
    body = "\n".join(out).strip()
    body = KEY_BRACKET.sub("", body).rstrip()
    if body.startswith("- "):
        body = body[2:]
    return body


def table_rows(lines: list[str], start: int, end: int):
    """Yield (line_number, cells) for Markdown table rows between start and end (1-based, inclusive)."""
    for number in range(start, end + 1):
        line = lines[number - 1]
        if not line.startswith("|") or re.match(r"^\|[-|\s]+\|$", line):
            continue
        cells = [c.strip() for c in split_cells(line)]
        yield number, cells


def split_cells(line: str) -> list[str]:
    cells, buf, tick = [], "", False
    for ch in line.strip()[1:-1] if line.strip().endswith("|") else line.strip()[1:]:
        if ch == "`":
            tick = not tick
        if ch == "|" and not tick:
            cells.append(buf)
            buf = ""
        else:
            buf += ch
    cells.append(buf)
    return cells


def rules_claims(text: str) -> list[dict]:
    lines = text.splitlines()
    heads = [(n, l) for n, l in enumerate(lines, 1) if l.startswith("## ") or l.startswith("### ")]

    def span(title_start: str):
        for i, (n, l) in enumerate(heads):
            if l.lstrip("#").strip().startswith(title_start):
                end = heads[i + 1][0] - 1 if i + 1 < len(heads) else len(lines)
                return n, end
        # tracker #224 (part B moved section E to theory/history/): an absent section holds no claims (an empty span).
        # Its rows then leave the register's approved claims, and the rule on claims that leave (unretired_rows) fails
        # every one that no declared retirement or succession accounts for, so an absent section is never silently
        # accepted.
        return 1, 0

    claims = []

    def add(ref, number, statement, sources, approval, scope, plain=None, lean=None, status="approved", end=None):
        claims.append(
            {
                "ref": ref,
                "line": number,
                "end": end or number,
                "statement": statement,
                "plain": plain,
                "sources": sources,
                "approval": approval,
                "scope": scope,
                "lean": lean,
                "status": status,
            }
        )

    s, e = span("A. Axioms")
    for number, cells in table_rows(lines, s, e):
        if re.fullmatch(r"A\d+", cells[0]):
            add(f"RULES {cells[0]}", number, cells[1], cells[3], "S52", "formal encoding", plain=cells[2])
    for number in range(s, e + 1):
        line = lines[number - 1]
        if line.startswith("- ") and number > s:
            add(f"RULES A not-axiom {number}", number, line[2:], "", "S52", "formal encoding: what is left out")
    s, e = span("B. Definitions")
    for number, cells in table_rows(lines, s, e):
        if re.fullmatch(r"D\d+", cells[0]):
            add(f"RULES {cells[0]}", number, cells[1], cells[2], "S52", "formal encoding")
    s, e = span("C. The State Law")
    fence = [n for n in range(s, e + 1) if lines[n - 1].startswith("```")]
    if len(fence) >= 2:
        body = "\n".join(lines[fence[0] : fence[1] - 1])
        add("RULES C outcome", fence[0] + 1, body, "S42", "S52", "formal encoding", end=fence[1] - 1)
    clause = 0
    for number, cells in table_rows(lines, s, e):
        if cells[0] in {"Clause"}:
            continue
        clause += 1
        add(f"RULES C clause {clause}", number, cells[0], cells[1], "S52", "formal encoding")
    s, e = span("D. Target theorems")
    for number, cells in table_rows(lines, s, e):
        if re.fullmatch(r"T\d+", cells[0]):
            add(f"RULES {cells[0]}", number, cells[1], cells[3], "S52", "formal encoding: target theorem", plain=cells[2])
    s, e = span("E. The interior")
    e1, _ = span("E1.")
    for number in range(s, e1):
        line = lines[number - 1]
        if line.startswith("- "):
            add(f"RULES E plain {number}", number, line[2:], "G32, G33", "INTERIOR", "interior adoption")
    s, e = span("E1.")
    for number, cells in table_rows(lines, s, e):
        if re.fullmatch(r"D\d+", cells[0]):
            add(f"RULES {cells[0]}", number, cells[1], cells[3], "INTERIOR", "interior adoption", plain=cells[2])
    for number in range(s, e + 1):
        line = lines[number - 1]
        if line.startswith("**Still ADDED") or line.startswith("Encoding choices:"):
            add(f"RULES E1 added {number}", number, line, "", None, "encoding choice, marked not ruled", status="unapproved")
    s, e = span("E2.")
    for number, cells in table_rows(lines, s, e):
        if re.fullmatch(r"T\d+", cells[0]):
            add(f"RULES {cells[0]}", number, cells[1], "G32, G33", "INTERIOR", "interior adoption: core", plain=cells[2], lean=cells[3])
    s, e = span("E3.")
    for number in range(s, e + 1):
        line = lines[number - 1]
        if line.startswith("**Condition for every row:**") or line.startswith("**Models**"):
            add(f"RULES E3 note {number}", number, line, "G08, S50", "INTERIOR", "interior adoption: conditional links")
    for number, cells in table_rows(lines, s, e):
        if re.fullmatch(r"T\d+", cells[0]):
            add(f"RULES {cells[0]}", number, cells[1], "G32, G33", "INTERIOR", "interior adoption: conditional links", lean=cells[2])
    s, e = span("E4.")
    for number in range(s, e + 1):
        line = lines[number - 1]
        if line.startswith("- "):
            # A later, explicitly cited status ruling supersedes this section's
            # historical adoption binding; it does not adopt a proof claim.
            cited = re.search(r"\[(W-\d{3,})\]\s*$", line)
            approval = cited.group(1) if cited else "INTERIOR"
            scope = "cited proof-status ruling" if cited else "interior adoption: limits"
            add(f"RULES E4 {number}", number, line[2:], "G32, G33", approval, scope)
    for title, reason in (("E5.", "consequence listed for Will; not separately ruled"), ("E6.", "pending text; nothing recorded until Will says yes")):
        s, e = span(title)
        for number in range(s + 1, e + 1):
            if lines[number - 1].strip():
                add(f"RULES {title.rstrip('.')} {number}", number, lines[number - 1].strip(), "", None, reason, status="unapproved")
    return claims


# tracker #214: comparison_rows and line_ranges, which read design/THEORY-TEXT-COMPARISON.md's CURRENT-POSITION line
# numbers (canonicle revision 45d302bb), are gone with the only use of them; see build.


# ---------------------------------------------------------------- records


def parse_header(text: str) -> dict | None:
    lines = text.splitlines()
    index = 0
    while index < len(lines) and (not lines[index].strip() or lines[index].startswith("# ")):
        index += 1
    if index >= len(lines) or not lines[index].startswith("```"):
        return None
    header = {}
    for line in lines[index + 1 :]:
        if line.startswith("```"):
            return header
        if ":" in line:
            key, value = line.split(":", 1)
            header[key.strip()] = value.strip()
    return None


def section_text(text: str, names: tuple[str, ...]) -> str | None:
    match = None
    for name in names:
        match = re.search(rf"^## {re.escape(name)}\s*\n(.*?)(?=^## |\Z)", text, re.M | re.S)
        if match:
            break
    if not match:
        return None
    paragraphs = [p.strip() for p in match.group(1).strip().split("\n\n") if p.strip()]
    return paragraphs[0] if paragraphs else None


def record_files(program: Path) -> list[tuple[str, Path]]:
    # tracker #214: only the record files git tracks (staged ones included), so an untracked draft never fails the
    # check; when git cannot say (a scratch copy outside a repository), every file in the folder, as before.
    tracked = tracked_files(program)
    found = []
    for prefix, folders in RECORD_FOLDERS.items():
        for folder in folders:
            base = program / folder
            if base.is_dir():
                for path in sorted(base.glob("*.md")):
                    if tracked is not None and relative(path, program) not in tracked:
                        continue
                    if RECORD_FILE.match(path.name):
                        found.append((prefix, path))
    for folder in APPLICATION_FOLDERS:
        apps = program / folder
        if apps.is_dir():
            for path in sorted(apps.glob("*/instruments/*.md")):
                if RECORD_FILE.match(path.name):
                    found.append(("I", path))
    for folder in EXPERIMENT_FOLDERS:
        experiments = program / folder
        if experiments.is_dir():
            for path in sorted(experiments.glob("*/*/PROTOCOL.md")):
                # experiments/runs/canonicle/ is read as its own folder above.
                if folder == "../experiments/runs" and path.parts[-3] == "canonicle":
                    continue
                if path.parts[-3].startswith("TEMPLATE"):
                    continue
                # A frozen run kept under its original folder name with no fenced record header is not an
                # E- record (Canonicle research runs that predate the register); it is read as a folder, not
                # validated. A header in such a folder, or a <yyyymmdd>-run-NN folder, is always validated.
                if not RUN_DIR.match(path.parent.name) and "```text\nid:" not in path.read_text(encoding="utf-8"):
                    continue
                found.append(("E", path))
    return found


def relative(path: Path, program: Path) -> str:
    """Return a record path relative to the program root, with ../ for the Canonicle cluster."""
    return Path(os.path.relpath(path, program)).as_posix()


def check_records(program: Path, claim_map_ids: set[str], register_rows: list[dict]) -> tuple[list[str], dict]:
    errors = []
    records = {}
    for prefix, path in record_files(program):
        rel = relative(path, program)
        header = parse_header(path.read_text(encoding="utf-8"))
        if header is None:
            errors.append(f"{rel}: missing fenced key: value header")
            continue
        spec = RECORD_TYPES[prefix]
        for key in spec["required"]:
            if key not in header:
                errors.append(f"{rel}: missing header field {key}")
        rid = header.get("id", "")
        match = RECORD_ID.match(rid)
        if not match or match.group(1) != prefix:
            errors.append(f"{rel}: id {rid!r} is not a {prefix}-NNN identifier")
            continue
        if prefix == "E":
            if not RUN_DIR.match(path.parent.name):
                errors.append(f"{rel}: run folder must be <yyyymmdd>-run-NN")
        elif not path.name.startswith(rid + "-"):
            errors.append(f"{rel}: file name must start with {rid}-")
        status = header.get("status", "").split()[0] if header.get("status") else ""
        if status and status not in spec["statuses"]:
            errors.append(f"{rel}: status {status!r} not in {sorted(spec['statuses'])}")
        if rid in records:
            errors.append(f"{rel}: id {rid} already used by {records[rid]['path']}")
            continue
        records[rid] = {"prefix": prefix, "path": rel, "header": header, "file": path}
    for rid, record in records.items():
        spec = RECORD_TYPES[record["prefix"]]
        for key in spec["links"]:
            for target in LINK_ID.finditer(record["header"].get(key, "")):
                tid = f"{target.group(1)}-{target.group(2)}"
                if tid not in records:
                    errors.append(f"{record['path']}: {key} link {tid} does not resolve")
        for cid in re.findall(r"[a-z][a-z0-9-]+", record["header"].get("claim-map", "")):
            if cid not in claim_map_ids:
                errors.append(f"{record['path']}: claim-map id {cid} not in proofs/claim-map.json")
    retired = {r["id"] for r in register_rows if r.get("status") == "retired"}
    for rid in records:
        if rid in retired:
            errors.append(f"{records[rid]['path']}: id {rid} was retired in the register and cannot be reused")
    return errors, records


def check_indexes(program: Path, records: dict) -> list[str]:
    errors = []
    for prefix, folders in RECORD_FOLDERS.items():
        folder = folders[0]
        readme = program / folder / "README.md"
        if not readme.is_file():
            errors.append(f"{folder}/README.md: missing index")
            continue
        listed = re.findall(rf"^\| ({prefix}-\d{{3,}}) \|", readme.read_text(encoding="utf-8"), re.M)
        if len(listed) != len(set(listed)):
            errors.append(f"{folder}/README.md: duplicate id in index")
        for rid, record in records.items():
            if record["prefix"] == prefix and rid not in listed:
                # tracker #214: the one command that writes the missing row (record_indexes.py) is named.
                errors.append(f"{folder}/README.md: {rid} missing from index: run `make pins`")
    return errors


# ---------------------------------------------------------------- build


def build(root: Path = OBELISK, previous: list[dict] | None = None, refused: list | None = None,
          guard: bool = True, amended: list | None = None,
          positions: dict | None = None, committed: set | None = None) -> tuple[list[dict], list[str]]:
    """Rebuild the register rows from the carriers.

    tracker #214, review finding 1: ``committed`` is the set of ids in the register as committed (History.committed;
    None when git cannot say). A row minted since then whose words are gone again is dropped, not retired, and its
    number is used again (assign_ids), so a row that was never committed is never retired.

    tracker #214: nothing here depends on a line number staying put. Bindings quote the words they bind
    (resolve_anchor, theory_span); a recorded line is carried to the current text through the unchanged lines
    (LineMap), and ``positions`` (when a dict is given) receives those maps for the callers' own use.

    tracker #68: carrier rows the builder would mint (no live register row has the same match key)
    from a line with a dated note, or at a line whose register row was retired by hand, are refused:
    left out of the rows and appended to ``refused`` (when a list is given) with their reasons. A
    claim-map row bound to a refused line is refused with it. ``guard=False`` gives the unguarded
    rebuild, for tests only; no command passes it.

    tracker #211 (P3): a CURRENT-POSITION paragraph is registered one tagged segment at a time
    (split_at_tags), each under its own ruling tag. A carrier text that is a live row's recorded statement
    with one dated amendment inserted (a span citing a TC- or W- id, which the row's hand note records) binds
    to that row; the amendment is kept out of the row and appended to ``amended``. What the register recorded
    and the text no longer shows is carried forward from ``previous`` (carry_forward, assign_ids).
    """
    program = root
    approvals = Approvals.load(root)
    recorded = {r.get("id"): r for r in previous or []}
    amendments: list[dict] = []
    bindings = json.loads(read(BINDINGS_PATH, root))
    claim_map = json.loads(read(CLAIM_MAP_PATH, root))
    claim_map_ids = {c["id"]: c for c in claim_map["claims"]}
    theory_text = read(THEORY_PATH, root)
    errors: list[str] = []
    section_approval = bindings["section_approvals"]

    bound_blocks, span_errors = cp_bound_blocks(read(CP_PATH, root), bindings.get("cp_span_approvals", []), approvals)
    if span_errors:
        return [], span_errors
    rules_text = read(RULES_PATH, root)
    rules = rules_claims(rules_text)
    # tracker #214: where each live row's recorded line is now, from the lines whose text is unchanged (LineMap).
    maps = line_maps(previous or [], {
        CP_PATH: [(block.start, block.text) for block, _ in bound_blocks],
        RULES_PATH: [(claim["line"], claim["statement"]) for claim in rules],
    }, {CP_PATH: read(CP_PATH, root).count("\n") + 1, RULES_PATH: rules_text.count("\n") + 1})
    if positions is not None:
        positions.update(maps)
    live_at: dict[tuple[str, int], list[dict]] = {}
    for row in previous or []:
        if row.get("status") in LIVE:
            for ref in moved_refs(row, maps):
                live_at.setdefault(ref, []).append(row)
    anchors: list[tuple[str, str, str, str]] = []  # (path, section, carrier text, key), what a binding may quote

    statements: dict[str, dict] = {}
    order: list[str] = []

    def register(kind, statement, entry):
        key = match_key(kind, statement)
        if key not in statements:
            statements[key] = {"kind": kind, "statement": statement, "entries": []}
            order.append(key)
        statements[key]["entries"].append(entry)
        return key

    for block, explicit_approval in bound_blocks:
        if block.section not in section_approval:
            errors.append(f"{CP_PATH}:{block.start}: section {block.section!r} has no section approval binding")
            continue
        sect = section_approval[block.section]
        keys = [k for k in block.keys if k in approvals.rows]
        candidates = unique([sect] + keys + ([explicit_approval] if explicit_approval else []))
        governing = explicit_approval or approvals.latest(candidates)
        # tracker #214: no comparison rows from line numbers. design/THEORY-TEXT-COMPARISON.md cites CURRENT-POSITION
        # lines at canonicle revision 45d302bb, which no longer match; a CURRENT-POSITION row keeps the pairing the
        # register recorded (carry_forward) and a new row gets none, as before.
        th, cmp_ids = [], []
        statement, amendment = bind_amendment(block.text, (CP_PATH, block.start), governing, live_at)
        if amendment:
            amendments.append(dict(amendment, label=f"{CP_PATH}:{block.start}", field="statement"))
        key = register(
            "carrier",
            statement,
            {
                "path": CP_PATH,
                "lines": [block.start, block.end],
                "section": block.section,
                "keys": block.keys,
                "governing": governing,
                "candidates": candidates,
                "basis": "exact carrier span binding" if explicit_approval else
                         ("cited ruling" if governing in keys else "section approval"),
                "th": th,
                "comparison": cmp_ids,
                "segment": (block.segment, block.segments),
                "untagged_tail": block.untagged_tail,
                "tail_refs": block.tail_refs,
                "unresolved": block.unresolved,
            },
        )
        anchors.append((CP_PATH, block.section, block.text, key))

    rules_ref: dict[str, str] = {}
    for claim in rules:
        if claim["approval"] and claim["approval"] not in approvals.rows:
            errors.append(f"{RULES_PATH}:{claim['line']}: unknown explicit approval {claim['approval']}")
        sources = claim["sources"] or ""
        keys = expand(S_KEY, sources, "S") + expand(G_KEY, sources, "G", 2)
        entry = {
            "path": RULES_PATH,
            "lines": [claim["line"], claim["end"]],
            "section": claim["ref"],
            "keys": unique(keys),
            "governing": claim["approval"],
            "candidates": unique([k for k in [claim["approval"]] + keys if k and k in approvals.rows]),
            "basis": claim["scope"],
            "plain": claim["plain"],
            "lean": claim["lean"],
            "status": claim["status"],
        }
        statement, amendment = bind_amendment(claim["statement"], (RULES_PATH, claim["line"]), claim["approval"], live_at)
        if amendment:
            amendments.append(dict(amendment, label=f"{RULES_PATH}:{claim['line']}", field="statement"))
        key = register("carrier", statement, entry)
        rules_ref[claim["ref"]] = key
        anchors.append((RULES_PATH, claim["ref"], claim["statement"], key))

    # Statements whose only verbatim source is the approval itself.
    for extra in bindings.get("approval_text", []):
        if extra["approval"] not in approvals.rows:
            errors.append(f"{BINDINGS_PATH}: approval {extra['approval']} not in {APPROVALS_PATH}")
            continue
        # tracker #214: each THEORY.md location quotes its text ({"text": ...}); a [first, last] pair names lines.
        th = []
        for location in extra.get("locations", []):
            if not isinstance(location, dict):
                errors.append(f"{BINDINGS_PATH}: approval_text {extra['ref']!r}: location {location!r} names line "
                              f"numbers; quote the text instead (run python3 {MIGRATION_HINT})")
                continue
            span, problem = theory_span(theory_text, location.get("text"))
            if problem:
                errors.append(f"{BINDINGS_PATH}: approval_text {extra['ref']!r}: location {problem}")
            else:
                th.append(span)
        register(
            "approval-text",
            extra["quote"],
            {
                "path": APPROVALS_PATH,
                "lines": None,
                "section": extra["ref"],
                "keys": [],
                "governing": extra["approval"],
                "candidates": [extra["approval"]],
                "basis": extra["note"],
                "th": th,
            },
        )

    # TH-only and other editorial claims with no approval found. tracker #214: each quotes its THEORY.md text
    # ("text"); the lines are where that text is now. A "lines" pair named lines and moved when THEORY.md grew.
    for extra in bindings["unapproved_editorial"]:
        if "text" not in extra:
            errors.append(f"{BINDINGS_PATH}: unapproved_editorial {extra.get('ref')!r} names line numbers; quote the "
                          f"text instead (run python3 {MIGRATION_HINT})")
            continue
        span, problem = theory_span(theory_text, extra["text"])
        if problem:
            errors.append(f"{BINDINGS_PATH}: unapproved_editorial {extra.get('ref')!r}: text {problem}")
            continue
        register(
            "editorial",
            extra["text"],
            {"path": THEORY_PATH, "lines": list(span), "section": extra["ref"], "note": extra["note"],
             "status": "unapproved"},
        )

    rows: list[dict] = []
    approved = unapproved = 0
    for key in order:
        item = statements[key]
        entries = item["entries"]
        statuses = {e.get("status", "approved") for e in entries}
        governing_keys = [e["governing"] for e in entries if e.get("governing")]
        governing = approvals.latest(governing_keys) if governing_keys else None
        row = {
            "key": key,
            "kind": item["kind"],
            "statement": item["statement"],
            "carriers": [
                {k: v for k, v in (("path", e["path"]), ("lines", e["lines"]), ("section", e["section"])) if v is not None}
                for e in entries
            ],
        }
        if governing and "approved" in statuses:
            quote, how = approvals.quote(governing, item["statement"])
            approval = approvals.rows[governing]
            primary = next(e for e in entries if e.get("governing") == governing)
            row["status"] = "approved"
            row["approval"] = {
                "key": governing,
                "date": approval["date"],
                "source": approval["source"],
                "quote": quote,
                "quote_match": how,
                "basis": primary["basis"],
                "carrier": {"path": primary["path"], "line": primary["lines"][0] if primary["lines"] else None},
            }
            earlier = unique(
                k
                for e in entries
                for k in e.get("candidates", [])
                if k != governing and k in approvals.rows and approvals.order(k) < approvals.order(governing)
            )
            row["supersedes"] = [{"key": k, "date": approvals.rows[k]["date"]} for k in sorted(earlier, key=approvals.order)]
            approved += 1
        else:
            row["status"] = "unapproved"
            row["source"] = {"path": entries[0]["path"], "line": entries[0]["lines"][0]}
            row["note"] = entries[0].get("note") or entries[0].get("basis")
            unapproved += 1
        refs = unique(k for e in entries for k in e.get("keys", []) if not k.startswith("S"))
        if refs:
            row["source_keys"] = refs
        locations = []
        for e in entries:
            for a, b in e.get("th", []):
                locations.append({"path": THEORY_PATH, "lines": [a, b]})
            if e.get("lean"):
                locations.append({"path": LEAN_PATH, "declarations": e["lean"]})
        if locations:
            row["locations"] = dedupe_dicts(locations)
        comp = unique(c for e in entries for c in e.get("comparison", []))
        if comp:
            row["comparison_rows"] = comp
        plain = next((e.get("plain") for e in entries if e.get("plain")), None)
        if plain:
            row["plain"] = plain
        rows.append(row)

    # tracker #68: never mint a row from a line marked superseded, reopened, withdrawn or reversed.
    refusals = refuse_noted(rows, previous or [], approvals, statements) if guard else []
    refused_keys = {entry["row"]["key"]: entry for entry in refusals}
    rows = [r for r in rows if r["key"] not in refused_keys]

    # Claim-map rows: one per proof claim id, bound to carrier rows by Hermes.
    key_to_row = {r["key"]: r for r in rows}
    cm_bindings = bindings["claim_map"]

    def resolve_bound(ref) -> tuple[str, str | None, str | None]:
        """tracker #214: (label, key, problem) for one bound_to entry: a stable RULES label ("RULES A1") or an
        anchor quoting the bound claim's words. A ref that names a line ("CP L77", "RULES E4 156") is refused."""
        if isinstance(ref, dict):
            key, problem = resolve_anchor(ref, anchors)
            return anchor_label(ref), key, problem
        if isinstance(ref, str) and LINE_NUMBERED_REF.match(ref):
            return ref, None, (f"bound carrier ref {ref!r} names a line number, which moves when the text grows; "
                               f"quote the claim's words instead (run python3 {MIGRATION_HINT})")
        if ref not in rules_ref:
            return str(ref), None, f"bound carrier ref {ref!r} not found"
        return ref, rules_ref[ref], None

    for cid, claim in claim_map_ids.items():
        binding = cm_bindings.get(cid)
        if binding is None:
            errors.append(f"claim-map id {cid} has no row binding and no stated reason")
            continue
        if "reason" in binding:
            continue
        resolved = [resolve_bound(ref) for ref in binding["bound_to"]]
        held = [(label, key) for label, key, problem in resolved if key is not None and key in refused_keys]
        if held and resolved[0][1] is not None and resolved[0][1] in refused_keys:
            # The row's statement and approval would be copied from a refused line: refuse it too.
            refusals.append(refused_claim_map(cid, claim, binding, held, resolved[0], refused_keys))
            continue
        bound = []
        for label, key, problem in resolved:
            if problem:
                errors.append(f"claim-map {cid}: {problem}")
                continue
            if key in refused_keys:
                # A later bound line is refused: the row keeps its own text and approval, without that binding.
                refused_keys[key].setdefault("unbound_claim_map", []).append(cid)
                continue
            bound.append(key_to_row[key])
        row = {"key": f"claim-map:{cid}", "kind": "claim-map", "claim_map_status": claim["status"], "proof_summary": claim["summary"]}
        primary = bound[0] if bound else None
        if binding.get("status") == "unapproved" or not primary or primary["status"] != "approved":
            row["status"] = "unapproved"
            row["statement"] = claim["summary"]
            row["source"] = {"path": CLAIM_MAP_PATH, "id": cid}
            row["note"] = binding.get("note")
            unapproved += 1
        else:
            row["status"] = "approved"
            row["statement"] = primary["statement"]
            row["approval"] = primary["approval"]
            row["supersedes"] = primary.get("supersedes", [])
            approved += 1
        row["bound_rows"] = [b["key"] for b in bound]
        row["locations"] = [{"path": CLAIM_MAP_PATH, "id": cid}] + [
            {"path": LEAN_PATH, "declarations": ", ".join(d["name"] for d in claim.get("declarations", []))}
        ] * bool(claim.get("declarations"))
        rows.append(row)
        for b in bound:
            b.setdefault("claim_map", []).append(cid)

    # Records: conjectures and hypotheses are claims.
    record_errors, records = check_records(program, set(claim_map_ids), previous or [])
    errors += record_errors
    errors += check_indexes(program, records)
    for rid in sorted(records):
        record = records[rid]
        if record["prefix"] not in {"C", "H"}:
            continue
        text = record["file"].read_text(encoding="utf-8")
        statement = section_text(text, ("Statement", "Statement (plain)")) or ""
        row = {"key": f"record:{rid}", "kind": "conjecture" if record["prefix"] == "C" else "hypothesis", "statement": statement}
        approval_key = record["header"].get("approval", "").split()[0] if record["header"].get("approval") else None
        if approval_key and approval_key in approvals.rows:
            quote, how = approvals.quote(approval_key, statement)
            a = approvals.rows[approval_key]
            row["status"] = "approved"
            row["approval"] = {"key": approval_key, "date": a["date"], "source": a["source"], "quote": quote, "quote_match": how, "basis": "record approval field", "carrier": {"path": record["path"], "line": 1}}
            approved += 1
        else:
            row["status"] = "unapproved"
            row["source"] = {"path": record["path"], "line": 1}
            row["note"] = f"record status {record['header'].get('status', '')}; no Will approval in the record header"
            unapproved += 1
        row["record_status"] = record["header"].get("status")
        row["locations"] = [{"path": record["path"]}]
        cm_ids = re.findall(r"[a-z][a-z0-9-]+", record["header"].get("claim-map", ""))
        if cm_ids:
            row["claim_map"] = cm_ids
        for lean_file in re.findall(r"[A-Za-z0-9_/]+\.lean", record["header"].get("lean", "")):
            row["locations"].append({"path": f"{LEAN_PATH}/{lean_file}"})
        rows.append(row)

    rows = assign_ids(rows, previous or [], committed)
    held_successions: dict[str, dict] = {}
    for succession in bindings.get("claim_successions", []):
        # tracker #214: the successor is named by its words ("to_text"), not by the line it sat on ("to_line").
        if "to_text" not in succession:
            errors.append(f"Invalid claim succession: {succession.get('from')}: to_line names a line number; quote "
                          f"the successor's words as to_text instead (run python3 {MIGRATION_HINT})")
            continue
        words = collapse(succession["to_text"])
        # tracker #214, review finding 3: to_text is the successor's first words, as an anchor's text is.
        at = [e for e in refusals if e["kind"] == "carrier" and words
              and collapse(e["row"]["statement"] or "").startswith(words)
              and any(path == succession["to_carrier"] for path, _ in e["refs"])]
        if at:
            # tracker #68: the successor line is refused, so no successor row exists to point at. The
            # retired row keeps the successor fields the register already holds; not a binding error.
            at[0].setdefault("held_successions", []).append(succession["from"])
            held_successions[succession["from"]] = at[0]
            continue
        old = next((r for r in rows if r["id"] == succession["from"]), None)
        targets = [r for r in rows if r.get("status") != "retired"
                   and any(c.get("path") == succession["to_carrier"] for c in r.get("carriers", []))
                   and words and collapse(r.get("statement") or "").startswith(words)
                   and r.get("approval", {}).get("key") == succession["approval"]]
        if old is None or old.get("status") != "retired" or len(targets) != 1:
            errors.append(f"Invalid claim succession: {succession['from']}"
                          + (f" (its successor's words match {len(targets)} rows)" if len(targets) != 1 else ""))
        else:
            old["successor_id"] = targets[0]["id"]
            old["successor_approval"] = succession["approval"]
            old["succession_reason"] = succession["reason"]
            if old.get("approval"):
                prior = {"key": old["approval"]["key"], "date": old["approval"]["date"]}
                targets[0]["supersedes"] = dedupe_dicts(targets[0].get("supersedes", []) + [prior])
    declared = {d.get("id") for d in bindings.get(RETIREMENTS_KEY, []) if isinstance(d, dict)} \
        if isinstance(bindings.get(RETIREMENTS_KEY, []), list) else set()
    apply_rulings(rows, approvals, errors, held_successions, recorded, declared)
    carry_forward(rows, recorded, approvals, amendments)
    for row in rows:
        if row["status"] == "approved":
            check_quote(row, approvals, errors)
        elif row["status"] == "unapproved" and "approval" in row:
            errors.append(f"{row['id']}: unapproved row carries an approval")
    if refused is not None:
        refused.extend(sorted(refusals, key=lambda e: (e["kind"] != "carrier", e["label_sort"])))
    if amended is not None:
        amended.extend(sorted(amendments, key=lambda e: (e["label"], e["field"])))
    return rows, errors


# ---------------------------------------------------------------- refusal guard (tracker #68)
#
# The carriers keep Will's approved words in place and append a dated note when a ruling supersedes,
# reopens, withdraws or reverses them (RULES.md line 3; TC-020, TC-022, TC-023). The builder keys rows
# by a hash of the whole carrier text, note included, so without this guard a rebuild would mint the
# note-bearing text as a new row under the line's approval (archive/records/runs/20261027-register-
# reconciliation/RECONCILIATION.md, item 1 for the head). The markers below are the ones those change
# records wrote into the carriers. The guard decides nothing about what the line means: it only
# refuses to mint, and lists the line for a person to settle.
# Review L1: stems, any case ("Supersedes", "withdrew", "reopens", "reverses", "Revised"), and ids of any digit count.
# "revis" is added to the five stems the head listed because the reviewer's planted "Revised 2026-10-27 (Will): ..."
# note carries no other marker.
NOTE_WORDS = re.compile(r"\b(supersed\w*|withdr\w*|reopen\w*|revers\w*|revis\w*|formerly)", re.I)
NOTE_CHANGE_RECORD = re.compile(r"\bTC-\d+\b")  # e.g. "(TC-020, W-018)", "Inapplicable to cells (TC-020)"
NOTE_APPROVAL_TAG = re.compile(r"\bW-\d+\b")     # e.g. "[W-020; W-026]", "(... W-026)", "W-1001"


def governed_by(key: str, governing: str | None, approvals: "Approvals | None") -> bool:
    """tracker #211 (P3): True when a cited W- id is the row's own approval or an earlier one (K1: the latest
    approval governs, so a ruling no later than the row's approval does not change what governs it)."""
    return (approvals is not None and governing in approvals.rows and key in approvals.rows
            and approvals.order(key) <= approvals.order(governing))


def note_markers(row: dict, approvals: "Approvals | None" = None, governing: str | None = None) -> list[str]:
    """The dated-note markers in a carrier row's text and its cited keys (bracket tags are stripped from
    the statement but kept in source_keys).

    tracker #211 (P3): with ``approvals`` given, a W- id that is the row's own ruling tag, or a ruling no later
    than the row's governing approval, is not a marker: the line's tag is its approval. A W- id later than that
    approval, or not a key in APPROVALS.jsonl, still is. Without ``approvals`` every W- id is a marker (#68).
    """
    text = row.get("statement") or ""
    reasons = []
    words = unique(m.group(1) for m in NOTE_WORDS.finditer(text))
    if words:
        reasons.append("dated-note word: " + ", ".join(words))
    changes = unique(NOTE_CHANGE_RECORD.findall(text))
    if changes:
        reasons.append("change-record reference: " + ", ".join(changes))
    tags = unique(NOTE_APPROVAL_TAG.findall(text) + [k for k in row.get("source_keys", []) if k.startswith("W-")])
    tags = [t for t in tags if not governed_by(t, governing, approvals)]
    if tags:
        reasons.append("W- tag: " + ", ".join(tags))
    return reasons


def segment_label(path: str, line: int, segment: tuple[int, int] | None) -> str:
    """'path:line' for a line's first (or only) segment; 'path:line#n' for its n-th tagged segment."""
    return f"{path}:{line}" if not segment or segment[0] == 1 else f"{path}:{line}#{segment[0]}"


def refuse_noted(rows: list[dict], previous: list[dict], approvals: "Approvals | None" = None,
                 statements: dict | None = None) -> list[dict]:
    """Refusals for carrier rows that a build would mint from a noted or hand-retired line.

    A row whose match key is already a live register row is not minted, so it is never refused here
    (its text and approval are the register's own). Every other carrier row is refused when its text
    carries a dated-note marker, or when it contains the statement of a register row that is retired
    and carries a hand note (tc_applied or tc_note): a retirement done by hand, whose words the carrier
    keeps in place. The second rule is keyed by the retired row's id and statement text, not by its
    stored line numbers, which go stale when a carrier line moves (review L3).

    tracker #211 (P3), the segment rules (``statements`` gives each row's carrier entries):
    - an untagged tail (text after a paragraph's last ruling tag, with no tag of its own) is refused: nothing
      names its approval, and the carriers write dated notes there;
    - a tagged segment whose paragraph ends in an untagged tail citing a W- ruling later than the segment's
      own approval is refused: that later ruling may govern it (K1), and only a person can say;
    - a segment whose trailing tag names no W-NNN key (a placeholder) is refused.
    """
    live = {r.get("key") for r in previous if r.get("status") in LIVE}
    hand_retired = [(r["id"], collapse(r["statement"])) for r in previous
                    if r.get("status") == "retired" and any(name in r for name in HAND_ADDED_FIELDS)
                    and collapse(r.get("statement") or "")]
    out = []
    for row in rows:
        if row["kind"] != "carrier" or row["key"] in live:
            continue
        governing = (row.get("approval") or {}).get("key")
        entries = (statements or {}).get(row["key"], {}).get("entries", [])
        reasons = note_markers(row, approvals, governing)
        for entry in entries:
            for tag in entry.get("unresolved", []):
                reasons.append(f"ruling tag {tag} names no W-NNN key in {APPROVALS_PATH}")
            if entry.get("untagged_tail"):
                reasons.append("untagged tail: text after its paragraph's last ruling tag, with no tag of its own")
            later = [k for k in entry.get("tail_refs", []) if not governed_by(k, governing, approvals)]
            if later:
                reasons.append(f"its paragraph ends in an untagged note citing {', '.join(later)}, later than its "
                               f"approval {governing}: that ruling may govern it")
        reasons = unique(reasons)
        refs = carrier_refs(row)
        text = collapse(row.get("statement") or "")
        for rid, retired in hand_retired:
            if retired in text:
                reasons.append(f"contains the statement of {rid}, which the register retired by hand")
        if reasons:
            path, line = refs[0]
            segment = next((e.get("segment") for e in entries if e.get("path") == path), None)
            number = segment[0] if segment else 1
            out.append({"kind": "carrier", "label": segment_label(path, line, segment),
                        "label_sort": (path, line, number), "refs": refs,
                        "status": row["status"], "approval": governing, "reasons": reasons, "row": row})
    return out


AMENDMENT_REF = re.compile(r"\b(?:TC|W)-\d+\b")


def inserted_span(recorded: str, current: str) -> str | None:
    """tracker #211 (P3): the one span inserted into ``recorded`` that gives ``current``, when that span cites a
    change record or a ruling (TC-<n> or W-<n>): a dated amendment under the carriers' notes convention."""
    if not recorded or recorded == current or len(current) <= len(recorded):
        return None
    prefix = 0
    while prefix < len(recorded) and recorded[prefix] == current[prefix]:
        prefix += 1
    suffix = 0
    while suffix < len(recorded) - prefix and recorded[-1 - suffix] == current[-1 - suffix]:
        suffix += 1
    if prefix + suffix != len(recorded):
        return None
    span = current[prefix:len(current) - suffix]
    return span if span.strip() and AMENDMENT_REF.search(span) else None


def bind_amendment(statement: str, ref: tuple[str, int], governing: str | None,
                   live_at: dict) -> tuple[str, dict | None]:
    """tracker #211 (P3): bind an amended carrier line to its live row.

    When the carrier text at ``ref`` is the recorded statement of a live register row at that line with one
    dated amendment inserted, the row keeps its approved words: the builder registers the recorded statement
    (so the row keeps its id) and returns the amendment, which is listed and never minted. Only for a row that
    carries a hand note recording an amendment (tc_applied or tc_note), whose approval key is the line's
    governing approval, whose key is the hash of its statement, and that no session ruling revised.
    """
    for row in live_at.get(ref, []):
        if (row.get("kind") != "carrier" or "revised_from" in row
                or not any(name in row for name in HAND_ADDED_FIELDS)
                or (row.get("approval") or {}).get("key") != governing
                or match_key("carrier", row.get("statement") or "") != row.get("key")):
            continue
        span = inserted_span(row["statement"], statement)
        if span is not None:
            return row["statement"], {"id": row["id"], "text": span}
    return statement, None


def refused_claim_map(cid: str, claim: dict, binding: dict, held: list[tuple[str, str]],
                      first: tuple, refused_keys: dict) -> dict:
    """A claim-map row bound to a refused line: refused with it, since its bound rows cannot all exist.

    ``held`` is the (label, key) of each bound entry that is refused; ``first`` the resolved first bound entry."""
    row = {"key": f"claim-map:{cid}", "kind": "claim-map", "statement": claim["summary"], "status": "unapproved"}
    primary = refused_keys.get(first[1])
    if primary is not None and binding.get("status") != "unapproved" and primary["row"]["status"] == "approved":
        # What the builder would have emitted: the first bound row's statement and approval.
        row.update(statement=primary["row"]["statement"], status="approved", approval=primary["row"].get("approval"))
    return {"kind": "claim-map", "label": cid, "label_sort": (cid, 0), "refs": [], "status": row["status"],
            "approval": (row.get("approval") or {}).get("key"),
            "reasons": [f"bound to refused line {refused_keys[key]['label']} ({label})" for label, key in held],
            "row": row}


def apply_rulings(rows: list[dict], approvals: Approvals, errors: list[str], held: dict | None = None,
                  recorded: dict | None = None, declared: set | None = None) -> None:
    """Apply Will's per-claim session rulings (APPROVALS.jsonl rows with ``rules_on``).

    A ruling names one register id and one of approve, reject or revise. Revise
    carries the exact wording Will accepted; it becomes the row statement and the
    carrier text is kept in ``revised_from``. Later rulings on the same id win (K1).

    tracker #211 (P3): ``revised_from`` is the text the revision replaced. Once the register has recorded it
    (``recorded``: the register's rows by id), it is kept: the carrier now holds the revised wording, so its
    current text is not what Will revised.
    """
    by_id = {r["id"]: r for r in rows}
    keys = sorted((k for k, a in approvals.rows.items() if a.get("rules_on")), key=approvals.order)
    for key in keys:
        a = approvals.rows[key]
        target = a["rules_on"]
        row = by_id.get(target.get("id"))
        if row is not None and row.get("status") == "retired" and row["id"] in (held or {}):
            # tracker #68: its successor line is refused; the historical ruling stays as recorded. Say so (review L4).
            held[row["id"]].setdefault("skipped_rulings", []).append(f"{key} on {row['id']}")
            continue
        if row is not None and row.get("status") == "retired":
            successor = by_id.get(row.get("successor_id"))
            successor_key = row.get("successor_approval")
            if (successor and successor.get("status") == "approved"
                    and successor.get("approval", {}).get("key") == successor_key
                    and successor_key in approvals.rows
                    and approvals.order(successor_key) > approvals.order(key)):
                continue  # Historical ruling retained; never resurrect a superseded carrier.
        if row is not None and row.get("status") == "retired" and (
                row["id"] in (declared or ()) or row.get("retirement_ruling")):
            # tracker #224: a row retired under a declaration (named in retirements now, or retired so in the register)
            # keeps the ruling it had; the ruling is history with it. The declaration itself is judged by
            # settle_retirements, and `build` stops if it fails, so this skips only for a declared row.
            continue
        if row is None or row.get("status") == "retired":
            errors.append(f"{APPROVALS_PATH}: {key} rules on unknown or retired id {target.get('id')!r}")
            continue
        ruling = target.get("ruling")
        if ruling not in {"approve", "reject", "revise"}:
            errors.append(f"{APPROVALS_PATH}: {key} has unknown ruling {ruling!r}")
            continue
        if ruling == "revise" and not target.get("wording"):
            errors.append(f"{APPROVALS_PATH}: {key} revise without wording")
            continue
        record = {
            "key": key,
            "date": a["date"],
            "source": a["source"],
            "quote": a["verbatim"],
            "quote_match": "session-ruling",
            "basis": f"session ruling: {ruling}",
        }
        carrier = row.get("source") or (row.get("approval") or {}).get("carrier")
        earlier = [row["approval"]["key"]] if row.get("approval") else []
        if ruling == "reject":
            row.pop("approval", None)
            row.pop("supersedes", None)
            row["status"] = "rejected"
            row["ruling"] = record
            row["source"] = carrier
            row["note"] = "rejected by Will"
            continue
        if ruling == "revise":
            kept = (recorded or {}).get(row["id"], {}).get("revised_from")
            if kept and "revised_from" not in row:
                row["revised_from"] = kept
            row.setdefault("revised_from", row["statement"])
            row["statement"] = target["wording"]
            row["carrier_note"] = "the carrier text predates the revision; the statement is the wording Will approved"
        row.pop("source", None)
        row.pop("note", None)
        row.pop("ruling", None)
        row["status"] = "approved"
        row["approval"] = dict(record, carrier=carrier)
        prior = [s for s in row.get("supersedes", []) if s["key"] in approvals.rows]
        prior += [{"key": k, "date": approvals.rows[k]["date"]} for k in earlier if k in approvals.rows]
        row["supersedes"] = dedupe_dicts(prior)


def carry_forward(rows: list[dict], recorded: dict, approvals: Approvals, amendments: list[dict]) -> None:
    """tracker #211 (P3): carry forward, for a row the register already holds under the same id, what the
    register recorded and the current text cannot give back. The compared content (statement, status, approval
    key and quote) and the carrier positions are always the rebuild's own; so is everything not listed here.

    - hand fields (tc_applied, tc_note, notes): written by hand when a theory change was applied; never derived.
    - supersedes: an approval once listed as superseded stays listed, and the row's earlier approval joins the
      list when a later one governs. The list is ordered by approval order and never holds the governing key or
      a later one (K1), which also drops the self-reference a session revision used to add.
    - plain: when the RULES plain-words cell is the recorded plain words with one dated amendment inserted
      (inserted_span), the recorded words are kept and the amendment is listed, as for statements.
    - note: when the recorded note is the builder's note followed by more text, the addition is a hand note.
    - a row revised by hand under a change record (revised_from recorded with no session ruling; TC-021 deleted
      a reversed sentence this way) keeps revised_from and carrier_note while its statement is unchanged (tracker
      #214, recheck R2-2), and its recorded approval quote while its approval key is unchanged too and the quote is
      still verbatim in that approval.
    - comparison_rows and their THEORY.md locations, for CURRENT-POSITION rows: the comparison table
      (design/THEORY-TEXT-COMPARISON.md) cites CURRENT-POSITION lines at canonicle revision 45d302bb, which no
      longer match the text's lines, so matching them again would pair rows with the wrong comparison rows. A row
      keeps the pairing the register recorded; a new row gets none.
      A row bound to its amended line (bind_amendment) keeps its recorded plain words whatever the cell now
      says: the cell was amended with the line, and the whole cell is listed as the plain-words amendment.
    Rows retired in the register, and the pointer rows, are already copied as recorded (assign_ids).
    """
    bound = {a["id"] for a in amendments if a["field"] == "statement"}
    for row in rows:
        old = recorded.get(row["id"])
        if row.get("status") == "retired" or is_pointer_row(row):
            continue
        cp_only = row.get("kind") == "carrier" and row.get("carriers") and all(
            c.get("path") == CP_PATH for c in row["carriers"])
        old = old or {}
        if row.get("status") == "approved" and ("supersedes" in row or old.get("supersedes")):
            # Every approved row, new or recorded: the same order whatever the order of the steps that listed them.
            governing = row["approval"]["key"]
            listed = list(old.get("supersedes") or []) + list(row.get("supersedes") or [])
            earlier = (old.get("approval") or {}).get("key") if old.get("status") == "approved" else None
            if earlier in approvals.rows:
                listed.append({"key": earlier, "date": approvals.rows[earlier]["date"]})
            kept: dict[str, dict] = {}
            for item in listed:
                key = item.get("key")
                if (key in approvals.rows and governing in approvals.rows and key != governing
                        and approvals.order(key) < approvals.order(governing) and key not in kept):
                    kept[key] = item
            row["supersedes"] = sorted(kept.values(), key=lambda s: approvals.order(s["key"]))
        if not old:
            if cp_only:
                row.pop("comparison_rows", None)
                row.pop("locations", None)
            continue
        for name in HAND_ADDED_FIELDS:
            if name in old:
                row[name] = old[name]
        if isinstance(old.get("plain"), str) and isinstance(row.get("plain"), str) and row["plain"] != old["plain"]:
            span = inserted_span(old["plain"], row["plain"])
            if span is None and row["id"] in bound:
                span = row["plain"]
            if span is not None:
                refs = carrier_refs(row)
                label = f"{refs[0][0]}:{refs[0][1]}" if refs else row["id"]
                amendments.append({"label": label, "field": "plain", "id": row["id"], "text": span})
                row["plain"] = old["plain"]
        hand_revised = ("revised_from" in old and (old.get("approval") or {}).get("quote_match") != "session-ruling")
        if hand_revised and row.get("statement") == old.get("statement"):
            # A row revised by hand under a change record (TC-021 deleted a reversed sentence; no session ruling):
            # it keeps the text it replaced and its carrier note while its statement is unchanged (tracker #214, recheck
            # R2-2: they are never removed, and a later approval of the same words does not change what they replaced),
            # and the approval quote recorded for the approved words while its approval key is unchanged.
            for name in KEPT_FIELDS:
                if name in old:
                    row[name] = old[name]
            if (row.get("status") == old.get("status") == "approved"
                    and row["approval"]["key"] == old["approval"]["key"] in approvals.rows
                    and collapse(old["approval"]["quote"]) in collapse(
                        approvals.rows[old["approval"]["key"]]["verbatim"])):
                row["approval"] = dict(row["approval"], quote=old["approval"]["quote"],
                                       quote_match=old["approval"]["quote_match"])
        note, kept_note = row.get("note"), old.get("note")
        if (isinstance(note, str) and note and isinstance(kept_note, str) and kept_note.startswith(note + " ")
                and old.get("status") == row.get("status")):
            row["note"] = kept_note
        old_cp_only = old.get("kind") == "carrier" and old.get("carriers") and all(
            c.get("path") == CP_PATH for c in old["carriers"])
        if cp_only and old_cp_only:
            for name in ("comparison_rows", "locations"):
                if name in old:
                    row[name] = old[name]
                else:
                    row.pop(name, None)


def dedupe_dicts(items: list[dict]) -> list[dict]:
    seen, out = set(), []
    for item in items:
        signature = json.dumps(item, sort_keys=True)
        if signature not in seen:
            seen.add(signature)
            out.append(item)
    return out


def check_quote(row: dict, approvals: Approvals, errors: list[str]) -> None:
    approval = row.get("approval")
    if not approval or approval["key"] not in approvals.rows:
        errors.append(f"{row['id']}: approved row without a known approval")
        return
    if collapse(approval["quote"]) not in collapse(approvals.rows[approval["key"]]["verbatim"]):
        errors.append(f"{row['id']}: approval quote is not verbatim in {approval['key']}")


def assign_ids(rows: list[dict], previous: list[dict], committed: set | None = None) -> list[dict]:
    """Keep ids stable by match key; new claims get the next CL number; vanished claims retire.

    tracker #214, review finding 1: with ``committed`` (the ids of the register as committed; None when git cannot
    say), a live row of ``previous`` that is in no committed register and whose words are gone is dropped, not
    retired: it was minted by a build since the last commit (`make pins`, an edit, `make pins` again), and a row that
    was never committed is never retired (history rule iii). New CL numbers start after the highest committed one and
    skip the numbers still held, so a dropped number is used again. Without ``committed``, numbering is as before.
    """
    by_key = {r["key"]: r for r in previous if "key" in r}
    current_keys = {row["key"] for row in rows}
    dropped = set()
    if committed is not None:
        dropped = {old.get("id") for old in previous
                   if old.get("key") not in current_keys and old.get("status") != "retired"
                   and not is_pointer_row(old) and old.get("id") not in committed}
    held = {int(r["id"][3:]) for r in previous if r.get("id", "").startswith("CL-") and r["id"] not in dropped}
    if committed is not None:
        held |= {int(i[3:]) for i in committed if isinstance(i, str) and i.startswith("CL-") and i[3:].isdigit()}
        floor = max((int(i[3:]) for i in committed if isinstance(i, str) and i.startswith("CL-") and i[3:].isdigit()),
                    default=0)
    else:
        floor = max(held, default=0)
    number = floor

    def mint() -> str:
        nonlocal number
        number += 1
        while number in held:
            number += 1
        held.add(number)
        return f"CL-{number:03d}"

    out = []
    for row in rows:
        if row["key"].startswith("claim-map:"):
            row = {"id": row["key"].split(":", 1)[1], **row}
        elif row["key"].startswith("record:"):
            row = {"id": row["key"].split(":", 1)[1], **row}
        elif row["key"] in by_key:
            row = {"id": by_key[row["key"]]["id"], **row}
        else:
            row = {"id": mint(), **row}
        out.append(row)
    for old in previous:
        if old.get("id") in dropped:
            continue
        if old.get("key") not in current_keys:
            if old.get("status") == "retired" or is_pointer_row(old):
                # tracker #211 (P3): a row the register already retired stays exactly as recorded (its note may be
                # a hand note naming the ruling that retired it); the 17 pointer rows H-001 to H-017 stay exactly
                # as recorded, neither retired nor changed: kept as pointers on Will's pasted answer of 2026-11-13
                # (W-102, TC-042; tracker #48). (Reworded 2026-11-13, agent-written, tracker #212, review finding 8.)
                out.append(dict(old))
                continue
            retired = dict(old)
            retired["status"] = "retired"
            retired["note"] = "no longer present in the carriers or records; the id stays reserved"
            out.append(retired)
    seen = set()
    for row in out:
        if row["id"] in seen:
            raise SystemExit(f"duplicate register id {row['id']}")
        seen.add(row["id"])
    return sorted(out, key=sort_key)


def sort_key(row: dict):
    rid = row["id"]
    if rid.startswith("CL-"):
        return (0, int(rid[3:]), "")
    if RECORD_ID.match(rid):
        return (2, 0, rid)
    return (1, 0, rid)


def render(rows: list[dict]) -> str:
    return "".join(json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n" for r in rows)


def load_register(root: Path) -> list[dict]:
    path = root / REGISTER_PATH
    if not path.is_file():
        return []
    return [json.loads(l) for l in path.read_text(encoding="utf-8").splitlines() if l.strip()]


def counts(rows: list[dict]) -> dict:
    out = {}
    for row in rows:
        out[row["status"]] = out.get(row["status"], 0) + 1
    return out


# ---------------------------------------------------------------- statement check (tracker #57)
#
# 'check' compares the whole rendered register byte for byte, so any hand-added field makes it
# report "stale" on every input. 'check --statements' compares, by claim id, what a claim says,
# its status and its approval (key and quote), and whether its row exists. It never writes the
# register: the rebuild goes to a file in a scratch directory outside the repository.
#
# Exit codes: 0 no difference; 1 differences; 2 incomplete (the rebuild reported errors; a moved
# carrier line shows here as "layout changed"); 3 the register changed during the run; 4 crash;
# 5 refused --rebuild-out path.
#
# Limit: ids follow the builder's match keys, so a rebuild reproduces any id rename or swap made in
# the register. No rebuild comparison can see one. tracker #214, review finding 1: the guard is no longer a pinned
# copy of the 'committed map' sha256 but the history rules of plain `check` and `build` (history_errors), which
# compare the register with the one at the merge-base with main.

# Fields the builder can emit (read from build, apply_rulings, assign_ids and the succession step).
BUILDER_FIELDS = frozenset({
    "id", "key", "kind", "statement", "carriers", "status", "approval", "supersedes", "source", "note",
    "source_keys", "locations", "comparison_rows", "plain", "claim_map", "claim_map_status",
    "proof_summary", "bound_rows", "record_status", "revised_from", "carrier_note", "ruling",
    "successor_id", "successor_approval", "succession_reason",
    # tracker #224: a declared retirement (retired_row).
    "retirement_ruling", "retirement_tc", "retirement_moved_to", "retirement_reason",
})
# Fields present in the committed register that the builder never emits: notes added by hand when a
# theory change was applied (TC-020 onward; tracker #40, #47, #60). tracker #211 (P3): a rebuild now carries them
# forward from the register's row with the same id (carry_forward); 'notes' is reserved for the same use.
HAND_ADDED_FIELDS = ("tc_applied", "tc_note", "notes")
LIVE = frozenset({"approved", "unapproved", "rejected"})
# Rows exempt from comparison: exactly the 17 hypothesis rows whose records live in canonicle's
# ../experiments/ home, outside this repository (tracker #41). They are kept as pointers on Will's pasted
# answer of 2026-11-13 (W-102, TC-042; tracker #48). Any other row is compared, whatever its id.
# (Reworded 2026-11-13, agent-written, tracker #212, review finding 8.)
POINTER_ROWS = tuple(f"H-{n:03d}" for n in range(1, 18))
CATEGORIES = ("statement", "status", "approval", "gone", "returned", "added", "duplicate", "pointer_missing", "refused")
EXIT_PASS, EXIT_DIFFER, EXIT_INCOMPLETE, EXIT_REGISTER_CHANGED, EXIT_CRASH, EXIT_REFUSED, EXIT_RULE = 0, 1, 2, 3, 4, 5, 6


def is_pointer_row(row: dict) -> bool:
    rid = row.get("id")
    return rid in POINTER_ROWS and row.get("kind") == "hypothesis" and row.get("key") == f"record:{rid}"


def compared(row: dict) -> dict:
    """The content compared for a row: statement, status, approval key and approval quote."""
    approval = row.get("approval") or {}
    return {"statement": row.get("statement"), "status": row.get("status"),
            "approval_key": approval.get("key"), "approval_quote": approval.get("quote")}


def sha256_text(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def content_sha(row: dict | None) -> str:
    return "-" if row is None else sha256_text(json.dumps(compared(row), ensure_ascii=False, sort_keys=True))


def map_sha(rows: list[dict]) -> str:
    """sha256 of every row's id, key and compared content, in file order (hand fields excluded)."""
    lines = [json.dumps([r.get("id"), r.get("key"), compared(r)], ensure_ascii=False, sort_keys=True) for r in rows]
    return sha256_text("\n".join(lines))


def sha256_file(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest() if path.is_file() else "(missing)"


def carrier_refs(row: dict) -> list[tuple[str, int]]:
    return [(c["path"], c["lines"][0]) for c in row.get("carriers", []) if c.get("path") and c.get("lines")]


def word_diff(old: str, new: str, context: int = 8) -> str:
    """Word-level diff: [-removed-] {+added+}; long unchanged runs are shortened with '...'."""
    import difflib

    old, new = old or "", new or ""
    a, b = old.split(), new.split()
    if a == b:
        return "(whitespace only)" if old != new else "(same text)"
    out = []
    for op, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
        if op == "equal":
            run = a[i1:i2]
            if len(run) > 2 * context:
                head = run[:context] if out else []
                tail = run[-context:] if i2 < len(a) or j2 < len(b) else []
                run = head + ["..."] + tail
            out += run
            continue
        if i2 > i1:
            out.append("[-" + " ".join(a[i1:i2]) + "-]")
        if j2 > j1:
            out.append("{+" + " ".join(b[j1:j2]) + "+}")
    return " ".join(out)


def short(text: str, width: int = 160) -> str:
    flat = collapse(text or "")
    return flat if len(flat) <= width else flat[: width - 3] + "..."


def compare_statements(committed: list[dict], rebuilt: list[dict], refused: list[dict] | None = None) -> dict:
    """Compare two registers by claim id: statement, status, approval key and quote, row existence.

    tracker #68: lines the builder refused (``refused`` from build) are a category of their own.
    """
    result = {k: [] for k in CATEGORIES}
    result.update({"pointer": [], "fields": {}, "hand_added": {}, "undeclared": {}})
    result["refused_rows"] = {e["label"]: e for e in refused or []}
    result["refused"] = list(result["refused_rows"])
    seen: dict[str, int] = {}
    for row in committed:
        seen[row.get("id")] = seen.get(row.get("id"), 0) + 1
    result["duplicate"] = sorted(rid for rid, n in seen.items() if n > 1)
    old = {r["id"]: r for r in committed}  # the last copy of a duplicate id, as load order gives it
    new = {r["id"]: r for r in rebuilt}
    for rid, row in old.items():
        for name in row:
            if name in HAND_ADDED_FIELDS:
                result["hand_added"].setdefault(name, []).append(rid)
            elif name not in BUILDER_FIELDS:
                result["undeclared"].setdefault(name, []).append(rid)
    result["pointer_missing"] = [rid for rid in POINTER_ROWS if not (rid in old and is_pointer_row(old[rid]))]
    for rid in sorted(old, key=lambda i: sort_key(old[i])):
        o = old[rid]
        if is_pointer_row(o):
            result["pointer"].append(rid)
            continue
        n = new.get(rid)
        o_live = o.get("status") in LIVE
        n_live = n is not None and n.get("status") in LIVE
        if o_live and not n_live:
            result["gone"].append(rid)
        elif n_live and not o_live:
            result["returned"].append(rid)
        elif o_live and n_live:
            a, b = compared(o), compared(n)
            if a["statement"] != b["statement"]:
                result["statement"].append(rid)
            if a["status"] != b["status"]:
                result["status"].append(rid)
            if (a["approval_key"], a["approval_quote"]) != (b["approval_key"], b["approval_quote"]):
                result["approval"].append(rid)
            for name in set(o) | set(n):
                if name not in {"statement", "status", *HAND_ADDED_FIELDS} and o.get(name) != n.get(name):
                    result["fields"][name] = result["fields"].get(name, 0) + 1
    result["added"] = [r["id"] for r in rebuilt if r["id"] not in old and not is_pointer_row(r)]
    return result


def difference_entries(result: dict, committed: list[dict], rebuilt: list[dict]) -> list[tuple[str, str, str, str]]:
    """One (category, label, committed sha256, rebuild sha256) per difference; pins text, not only ids.

    The label is the id, except for an added carrier row, labelled by its first carrier path:line,
    because the builder numbers new CL ids in order of appearance.
    """
    old = {r["id"]: r for r in committed}
    new = {r["id"]: r for r in rebuilt}
    entries = []
    for category in CATEGORIES:
        for rid in result[category]:
            if category == "duplicate":
                copies = [r for r in committed if r.get("id") == rid]
                entries.append((category, rid, sha256_text("\n".join(content_sha(r) for r in copies)), "-"))
                continue
            if category == "pointer_missing":
                entries.append((category, rid, content_sha(old.get(rid)), "-"))
                continue
            if category == "refused":  # tracker #68: pins what the builder would have emitted there
                entries.append((category, rid, "-", content_sha(result["refused_rows"][rid]["row"])))
                continue
            label = rid
            if category == "added" and carrier_refs(new[rid]):
                path, line = carrier_refs(new[rid])[0]
                label = f"{path}:{line}"
            entries.append((category, label, content_sha(old.get(rid)), content_sha(new.get(rid))))
    return sorted(entries)


def statement_check(root: Path, rebuild_out: Path | None = None) -> int:
    """Rebuild into a scratch file outside the repository and compare it with the committed register."""
    import shutil
    import tempfile
    import traceback

    register = root / REGISTER_PATH
    before = sha256_file(register)
    print("Claims register statement check (tracker #57). The register is not written.")

    def finish(code: int) -> int:
        after = sha256_file(register)
        print(f"register sha256 after: {after} ({'unchanged' if after == before else 'CHANGED'})")
        if after != before:
            print("FAIL: the committed register changed during a read-only check", file=sys.stderr)
            return EXIT_REGISTER_CHANGED
        return code

    if rebuild_out is not None:
        target = rebuild_out.resolve()
        inside = target == root.resolve() or root.resolve() in target.parents
        if inside or target.exists():
            reason = "inside the repository" if inside else "already exists"
            print(f"refusing to write the rebuild to {rebuild_out}: {reason}", file=sys.stderr)
            return finish(EXIT_REFUSED)
    try:
        committed = load_register(root)
        print(f"register {REGISTER_PATH}: {len(committed)} rows, sha256 {before}")
        refused: list[dict] = []
        amended: list[dict] = []
        positions: dict = {}
        history = register_history(root)
        closed = fail_closed(history)
        if closed:
            # tracker #219, GR3 finding 8: no base, no comparison, no pass.
            print(closed, file=sys.stderr)
            return finish(EXIT_INCOMPLETE)
        retirements = Retirements()
        try:
            rows, errors = build(root, committed, refused=refused, amended=amended, positions=positions,
                                 committed=history.committed)
            # tracker #224: the declared retirements are written into the rebuild here as `build` writes them.
            rows, retirements = retirement_state(root, history, rows)
        except SystemExit as stop:  # assign_ids stops on a duplicate id in its own output; a malformed approvals row
            rows, errors = [], [f"build stopped: {stop}"]
        text = render(rows)
        if rebuild_out is not None:
            scratch, keep = target.parent, True
            scratch.mkdir(parents=True, exist_ok=True)
        else:
            scratch, keep = Path(tempfile.mkdtemp(prefix="claims-register-rebuild-")), False
            target = scratch / "CLAIMS.rebuild.jsonl"
        try:
            target.write_text(text, encoding="utf-8")
            rebuilt = [json.loads(l) for l in target.read_text(encoding="utf-8").splitlines() if l.strip()]
            print(f"rebuild {target}: {len(rebuilt)} rows, sha256 {sha256_file(target)}"
                  + ("" if keep else " (scratch; removed after the check)"))
        finally:
            if not keep:
                shutil.rmtree(scratch, ignore_errors=True)
        result = compare_statements(committed, rebuilt, refused)
        entries = difference_entries(result, committed, rebuilt)
        report(result, entries, committed, rebuilt, amended, positions)
        # tracker #214, review finding 2: a refused entry not known at the base fails check_all's statements lane.
        _, known_how, rewordings, new = refused_state(root, history, refused)
        print(f"Refused entries known: {known_how}")
        print(refused_count_line(len(refused), rewordings, new, known_how))
        for line in new_refused_lines(new, known_how):
            print(f"  {line}")
        # tracker #219: an invalid declaration makes the comparison incomplete (exit 2), which check_all fails.
        errors += rewordings.errors + retirements.errors
        # tracker #219, #224: both rules on approved claims run here as in plain `check` (exit 6 when either fails).
        # The rebuild is judged (a hand edit of the register itself is what the comparison above and plain `check`'s
        # history rules report), so that a difference and a broken rule are never confused.
        broken = (changed_approvals_in_tree(root, history) + unlicensed_in_tree(root, history, rows)
                  + unretired_in_tree(root, history, retirements, rows))
        print(f"approved claims new since the base without a licence, or left without a declared retirement: "
              f"{len(broken)}")
        print(f"{NEW_REFUSED_COUNT}{len(new)}" if history.base is not None else
              f"{NEW_REFUSED_COUNT}not checked ({history.how})")
    except Exception:  # F4: a crash must not look like "differences found"
        traceback.print_exc()
        print("CRASH: the statement check did not complete", file=sys.stderr)
        return finish(EXIT_CRASH)

    count = len(entries)
    code = finish(EXIT_DIFFER if count else EXIT_PASS)
    if code == EXIT_REGISTER_CHANGED:
        return code
    if errors:
        print("\n".join(errors), file=sys.stderr)
        if any("bound text" in e or "bound carrier ref" in e for e in errors):
            # tracker #214: bindings quote words, so this no longer means "a line moved".
            print("BINDING BROKEN: a claim-map binding in theory/claims-bindings.json quotes words that are no longer "
                  "in their carrier, or names a line. Same-id differences on claim-map rows above are not "
                  "trustworthy until the binding quotes the claim's current words.", file=sys.stderr)
        print("INCOMPLETE: the rebuild reported errors; the comparison above may be partial", file=sys.stderr)
        return EXIT_INCOMPLETE
    if broken:
        print("\n".join(broken), file=sys.stderr)
        print(f"RULE BROKEN: {len(broken)} lines above name approved claims that are new since the base without a "
              "licence, or that left it without a declared retirement", file=sys.stderr)
        return EXIT_RULE
    if count:
        parts = ", ".join(f"{len(result[k])} {k}" for k in CATEGORIES)
        print(f"FAIL: {count} differences ({parts})")
        return EXIT_DIFFER
    print("PASS: statement, status and approval match the rebuild for every compared row; "
          "no row appears or disappears.")
    print("The register is an index. It does not establish that a claim is true.")
    return EXIT_PASS


def report(result: dict, entries: list, committed: list[dict], rebuilt: list[dict],
           amended: list[dict] | None = None, positions: dict | None = None) -> None:
    old = {r["id"]: r for r in committed}
    new = {r["id"]: r for r in rebuilt}
    new_at: dict[tuple[str, int], list[str]] = {}
    for r in rebuilt:
        if r.get("status") in LIVE:
            for ref in carrier_refs(r):
                new_at.setdefault(ref, []).append(r["id"])
    # tracker #214: a committed row's recorded line, carried to the current text (positions from build).
    old_at: dict[tuple[str, int], list[str]] = {}
    for r in committed:
        for ref in moved_refs(r, positions):
            old_at.setdefault(ref, []).append(r["id"])

    print()
    print("Compared per row: statement, status, approval key, approval quote. Not compared: every other field.")
    for name in HAND_ADDED_FIELDS:
        ids = result["hand_added"].get(name, [])
        print(f"  hand-added field {name!r} (the builder never emits it): {len(ids)} rows")
    for name, ids in sorted(result["undeclared"].items()):
        print(f"  other field {name!r} the builder never emits: {len(ids)} rows: {', '.join(ids)}")
    if result["fields"]:
        listed = ", ".join(f"{k} {v}" for k, v in sorted(result["fields"].items()))
        print(f"  for information, rows whose other fields differ, by field: {listed}")
    pointer = result["pointer"]
    print(f"Pointer rows, not compared ({len(pointer)} of the {len(POINTER_ROWS)} listed): "
          f"{', '.join(pointer) if pointer else 'none'}")
    # Printed wording reworded 2026-11-13 (agent-written, tracker #212, review finding 8): W-102 decides tracker #48.
    print("  (H-001 to H-017: records outside this repository, kept as pointers (W-102))")

    print()
    print(f"Statement differs, same id ({len(result['statement'])}):")
    for rid in result["statement"]:
        print(f"  {rid} ({old[rid]['status']}): {word_diff(old[rid]['statement'], new[rid]['statement'])}")
    print(f"Status differs, same id ({len(result['status'])}):")
    for rid in result["status"]:
        print(f"  {rid}: register {old[rid]['status']}, rebuild {new[rid]['status']}")
    print(f"Approval key or quote differs, same id ({len(result['approval'])}):")
    for rid in result["approval"]:
        a, b = compared(old[rid]), compared(new[rid])
        print(f"  {rid}: register {a['approval_key']} {short(a['approval_quote'] or '', 80)!r}; "
              f"rebuild {b['approval_key']} {short(b['approval_quote'] or '', 80)!r}")
    print(f"In the register, no longer in the carriers or records; a rebuild would retire it ({len(result['gone'])}):")
    for rid in result["gone"]:
        o = old[rid]
        notes = [name for name in HAND_ADDED_FIELDS if name in o]
        marker = f"; hand note: {', '.join(notes)}" if notes else "; no hand note"
        print(f"  {rid} ({o['status']}{marker}): {short(o['statement'])}")
        for ref in moved_refs(o, positions):
            for nid in new_at.get(ref, []):
                # Rows already live in the register under the same id are unchanged neighbours
                # sharing the carrier line (span splitting), not the rewritten text.
                if nid != rid and old.get(nid, {}).get("status") not in LIVE:
                    print(f"    {ref[0]}:{ref[1]} now gives {nid}: {word_diff(o['statement'], new[nid]['statement'])}")
    print(f"Retired in the register, present again in the carriers ({len(result['returned'])}):")
    for rid in result["returned"]:
        print(f"  {rid}: {short(new[rid]['statement'])}")
    print(f"In the rebuild, not in the register ({len(result['added'])}):")
    for rid in result["added"]:
        n = new[rid]
        held = unique(i for ref in carrier_refs(n) for i in old_at.get(ref, []))
        where = ", ".join(f"{p}:{l}" for p, l in carrier_refs(n)) or (n.get("source") or {}).get("path", "")
        held_text = ", ".join("%s (%s)" % (i, old[i]["status"]) for i in held)
        note = f"; the register holds {held_text} there" if held else ""
        governing = (n.get("approval") or {}).get("key")
        status = f"{n['status']} under {governing}" if governing else n["status"]
        print(f"  {rid} ({n['kind']}, {status}) at {where}{note}: {short(n['statement'])}")
    print(f"Duplicate ids in the register ({len(result['duplicate'])}): {', '.join(result['duplicate']) or 'none'}")
    print_refused(list(result["refused_rows"].values()))
    print_amended(amended or [])
    print(f"Listed pointer rows missing or no longer pointer-shaped ({len(result['pointer_missing'])}): "
          f"{', '.join(result['pointer_missing']) or 'none'}")

    print()
    print("Fingerprint (sha256 of statement, status, approval key and quote; '-' = no such row):")
    for category, label, a, b in entries:
        print(f"  {category} {label} {a} {b}")
    print(f"committed map sha256: {map_sha(committed)}")
    print(f"rebuild map sha256: {map_sha(rebuilt)}")
    print(f"differences sha256: {sha256_text(json.dumps(entries))}")
    # tracker #211 (P3): not differences (each amended line binds to its row), but pinned so a reworded amendment shows.
    print(f"amendments sha256: {sha256_text(json.dumps(amendment_entries(amended or [])))}")
    print()


def stranded_rows(previous: list[dict], rows: list[dict], refused: list[dict],
                  maps: dict[str, "LineMap"] | None = None) -> list[str]:
    """tracker #211 (P3): ids live in the register that the rebuild would retire while a line they sit on is
    refused (the case tracker #68's stop exists for). A refused claim-map row strands the row of the same id.

    tracker #214: the line a row sat on is carried to the current text through ``maps`` (build's ``positions``), so
    lines added above it do not hide the stop; where the place is uncertain, any line it may be at counts."""
    now = {r["id"]: r for r in rows}
    refused_refs = {tuple(ref) for e in refused for ref in e["refs"]}
    refused_ids = {e["label"] for e in refused if e["kind"] == "claim-map"}
    out = []
    for old in previous:
        new = now.get(old.get("id"))
        if old.get("status") in LIVE and (new is None or new.get("status") == "retired"):
            if old.get("id") in refused_ids or any(ref in refused_refs for ref in moved_refs(old, maps)):
                out.append(old["id"])
    return out


def print_amended(amended: list[dict], stream=None) -> None:
    """tracker #211 (P3): dated amendments kept out of the rows whose approved words the carrier keeps."""
    stream = stream or sys.stdout
    print(f"Amended lines (tracker #211): {len(amended)}; each row keeps its recorded words and the amendment is "
          "not registered:", file=stream)
    for e in amended:
        print(f"  {e['label']} {e['field']} of {e['id']}: {short(e['text'])}", file=stream)


def amendment_entries(amended: list[dict]) -> list[tuple[str, str, str, str]]:
    """(label, field, row id, sha256 of the amendment text), sorted: pins the amendments' text."""
    return sorted((e["label"], e["field"], e["id"], sha256_text(e["text"])) for e in amended)


def print_refused(refused: list[dict], stream=None) -> None:
    """tracker #68: the lines the builder refused to mint, each with its reasons."""
    stream = stream or sys.stdout
    lines = sum(1 for e in refused if e["kind"] == "carrier")
    print(f"Refused (tracker #68): {lines} carrier lines and {len(refused) - lines} claim-map rows; "
          "no row is minted for them:", file=stream)
    for e in refused:
        governing = f" under {e['approval']}" if e.get("approval") else ""
        print(f"  {e['label']} ({e['kind']}, would be {e['status']}{governing}): {'; '.join(e['reasons'])}", file=stream)
        if e.get("held_successions"):
            print(f"    succession not applied (target line refused): {', '.join(e['held_successions'])}", file=stream)
        if e.get("skipped_rulings"):
            print(f"    rulings not re-applied (their row's successor line is refused): "
                  f"{', '.join(e['skipped_rulings'])}", file=stream)
        if e.get("unbound_claim_map"):
            print(f"    claim-map rows emitted without this binding: {', '.join(e['unbound_claim_map'])}", file=stream)
        print(f"    text: {short(e['row'].get('statement'))}", file=stream)


# ---------------------------------------------------------------- citation check (tracker #68)
#
# Register rows cite change records (TC-) and Will's approvals (W-), in hand notes and in builder fields
# alike. Nothing else resolves those citations (#60 review, finding 7; #62 RESULTS), so a note citing
# W-099 or TC-099 would pass every other check. This mode resolves them; it never writes the register.
# Review M1 and L2: every field of every row is read (statement included); a W- or TC- token of any digit
# count must be in canonical form (W-NNN as APPROVALS.jsonl keys it, TC-NNN as theory/changes/ names it)
# and must exist. Fields that hold a key, not prose, are resolved whatever their form: approval.key,
# supersedes[].key, successor_approval, every 'approvals' entry and tc_applied/tc_note 'tc' against
# APPROVALS.jsonl or theory/changes/, and successor_id against the register's own ids. Existence only: a real
# but unrelated record or ruling passes.
CITED_CHANGE_RECORD = re.compile(r"\bTC-\d+\b")
CITED_APPROVAL = re.compile(r"\bW-\d+\b")
CANONICAL_CHANGE_RECORD = re.compile(r"TC-\d{3}")
CANONICAL_APPROVAL = re.compile(r"W-\d{3}")
# Leaf paths (with list indexes removed) whose value is an approval key, a change record or a register id.
APPROVAL_KEY_PATHS = re.compile(r"^(approval\.key|supersedes\.key|successor_approval|retirement_ruling|.*\bapprovals)$")
CHANGE_RECORD_PATHS = re.compile(r"^((tc_applied|tc_note)(\.authority)?\.tc|retirement_tc)$")
REGISTER_ID_PATHS = re.compile(r"^successor_id$")


def citation_fields(row: dict) -> list[str]:
    return list(row)


def walk_strings(value, path: str):
    """Yield (path, key, value) for every leaf of a nested JSON value; key is the leaf's own dict key."""
    if isinstance(value, dict):
        for k, v in value.items():
            for item in walk_strings(v, f"{path}.{k}"):
                yield item if item[1] is not None else (item[0], k, item[2])
    elif isinstance(value, list):
        for i, v in enumerate(value):
            yield from walk_strings(v, f"{path}[{i}]")
    else:
        yield path, None, value


def dangling_citations(root: Path, rows: list[dict]) -> tuple[list[tuple[str, str, str, str]], dict]:
    """(row id, field path, cited id, problem) for each citation that does not resolve, and counts."""
    approvals = set(Approvals.load(root).rows)
    changes = root / "theory/changes"
    def change_exists(tc: str) -> bool:
        return any(changes.glob(f"{tc}-*.md"))
    ids = {r.get("id") for r in rows}
    found, counts = [], {"rows": 0, "fields": 0, "TC": 0, "W": 0, "approvals": 0, "ids": 0}
    for row in rows:
        fields = citation_fields(row)
        if fields:
            counts["rows"] += 1
        for name in fields:
            counts["fields"] += 1
            for path, key, value in walk_strings(row[name], name):
                shape = re.sub(r"\[\d+\]", "", path)
                rid = row.get("id")
                if APPROVAL_KEY_PATHS.match(shape):
                    counts["approvals"] += 1
                    if value not in approvals:
                        found.append((rid, path, str(value), f"not a key in {APPROVALS_PATH}"))
                    continue
                if REGISTER_ID_PATHS.match(shape):
                    counts["ids"] += 1
                    if value not in ids:
                        found.append((rid, path, str(value), f"not an id in {REGISTER_PATH}"))
                    continue
                if not isinstance(value, str):
                    continue
                if CHANGE_RECORD_PATHS.match(shape) and not CITED_CHANGE_RECORD.fullmatch(value):
                    found.append((rid, path, value, "not a TC-<n> id"))
                for tc in unique(CITED_CHANGE_RECORD.findall(value)):
                    counts["TC"] += 1
                    if not CANONICAL_CHANGE_RECORD.fullmatch(tc):
                        found.append((rid, path, tc, "not a canonical TC-NNN id (three digits, as theory/changes/ names them)"))
                    elif not change_exists(tc):
                        found.append((rid, path, tc, f"no theory/changes/{tc}-*.md"))
                for w in unique(CITED_APPROVAL.findall(value)):
                    counts["W"] += 1
                    if not CANONICAL_APPROVAL.fullmatch(w):
                        found.append((rid, path, w, f"not a canonical W-NNN id (three digits, as {APPROVALS_PATH} keys them)"))
                    elif w not in approvals:
                        found.append((rid, path, w, f"not a key in {APPROVALS_PATH}"))
    return found, counts


def citation_check(root: Path) -> int:
    import traceback

    register = root / REGISTER_PATH
    before = sha256_file(register)
    print("Claims register citation check (tracker #68). The register is not written.")
    try:
        rows = load_register(root)
        print(f"register {REGISTER_PATH}: {len(rows)} rows, sha256 {before}")
        found, counts = dangling_citations(root, rows)
        print(f"checked: {counts['rows']} rows, {counts['fields']} fields; {counts['TC']} TC- citations, "
              f"{counts['W']} W- citations, {counts['approvals']} approval keys, {counts['ids']} successor ids")
        print("fields checked: every field of every row; key fields (approval.key, supersedes[].key, successor_approval, "
              "approvals, tc, successor_id) resolved whatever their form; existence only")
        for rid, path, cited, problem in found:
            print(f"  DANGLING {rid} {path}: {cited} ({problem})")
    except Exception:
        traceback.print_exc()
        print("CRASH: the citation check did not complete", file=sys.stderr)
        found, code = None, EXIT_CRASH
    after = sha256_file(register)
    print(f"register sha256 after: {after} ({'unchanged' if after == before else 'CHANGED'})")
    if after != before:
        print("FAIL: the committed register changed during a read-only check", file=sys.stderr)
        return EXIT_REGISTER_CHANGED
    if found is None:
        return code
    if found:
        print(f"FAIL: {len(found)} citations do not resolve")
        return EXIT_DIFFER
    print("PASS: every cited TC- record, W- approval, approval key and successor id exists (existence only).")
    return EXIT_PASS


def main(argv: list[str] | None = None, root: Path = OBELISK) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = parser.add_subparsers(dest="command", required=True)
    chk = sub.add_parser("check")
    chk.add_argument("--statements", action="store_true",
                     help="compare statement, status, approval and row existence by id; never writes the register (tracker #57)")
    chk.add_argument("--rebuild-out", type=Path,
                     help="with --statements: keep the rebuild at this new file outside the repository")
    chk.add_argument("--citations", action="store_true",
                     help="resolve TC- and W- citations in hand-written register fields; never writes (tracker #68)")
    sub.add_parser("build")
    snap = sub.add_parser("approvals")
    snap.add_argument("--rulings", required=True, type=Path)
    args = parser.parse_args(argv)

    if args.command == "check" and args.rebuild_out is not None and not args.statements:
        parser.error("--rebuild-out requires --statements")
    if args.command == "check" and args.statements and args.citations:
        parser.error("--statements and --citations are separate checks; run them one at a time")
    if args.command == "check" and args.statements:
        return statement_check(root, args.rebuild_out)
    if args.command == "check" and args.citations:
        return citation_check(root)

    if args.command == "approvals":
        keys = set()
        for block in cp_blocks(read(CP_PATH, root)):
            keys.update(k for k in block.keys if k.startswith("S"))
        for claim in rules_claims(read(RULES_PATH, root)):
            keys.update(expand(S_KEY, claim["sources"] or "", "S"))
            if claim["approval"] and claim["approval"].startswith("S"):
                keys.add(claim["approval"])
        keys.update(v for v in json.loads(read(BINDINGS_PATH, root))["section_approvals"].values() if v.startswith("S"))
        rows = build_approvals(args.rulings, root, keys)
        # Session rulings are not in the private record; keep them.
        rows += [r for r in Approvals.load(root).rows.values() if r.get("rules_on")]
        (root / APPROVALS_PATH).write_text(render(rows), encoding="utf-8")
        print(f"wrote {APPROVALS_PATH}: {len(rows)} approvals")
        return 0

    previous = load_register(root)
    refused: list[dict] = []
    amended: list[dict] = []
    positions: dict = {}
    # tracker #214, review findings 1 and 2: the register's history in git, and the refused entries known at the base.
    history = register_history(root)
    closed = fail_closed(history)
    if closed:
        # tracker #219, GR3 finding 8: nothing is "not checked" and passes.
        print(closed, file=sys.stderr)
        return 1
    declared = {d.get("id") for d in (json.loads(read(BINDINGS_PATH, root)).get(RETIREMENTS_KEY) or [])
                if isinstance(d, dict)} if (root / BINDINGS_PATH).is_file() else set()
    problems = history_errors(previous, history, declared=declared)
    if args.command == "build" and problems:
        # Recheck R2-1: before building, so nothing the build would do with such a row (a flipped retired row's line
        # registered again, its note rewritten) is even tried.
        print("\n".join(problems), file=sys.stderr)
        print(f"BUILD STOPPED: {REGISTER_PATH} already breaks its history rules ({history_scope(history)}); "
              f"{REGISTER_PATH} and {REFUSED_PATH} not written. {HISTORY_REMEDY}", file=sys.stderr)
        return 1
    rows, errors = build(root, previous, refused=refused, amended=amended, positions=positions,
                         committed=history.committed)
    # tracker #224: the declared retirements, settled against the rebuild and written into it.
    rows, retirements = retirement_state(root, history, rows)
    text = render(rows)
    _, known_how, rewordings, new = refused_state(root, history, refused)
    refused_text = render_refused(refused, rewordings.provenance)
    if args.command == "build":
        if refused:
            print_refused(refused)
        if amended:
            print_amended(amended)
        if rewordings.errors:
            # tracker #219: a declared rewording that fails a condition is not written as accepted, nor at all.
            print("\n".join(rewordings.errors), file=sys.stderr)
            print(f"BUILD STOPPED: a declaration in {REWORDINGS_KEY} ({BINDINGS_PATH}) is invalid; {REGISTER_PATH} "
                  f"and {REFUSED_PATH} not written", file=sys.stderr)
            return 1
        if retirements.errors:
            print("\n".join(retirements.errors), file=sys.stderr)
            print(f"BUILD STOPPED: a declaration in {RETIREMENTS_KEY} ({BINDINGS_PATH}) is invalid; {REGISTER_PATH} "
                  f"and {REFUSED_PATH} not written", file=sys.stderr)
            return 1
        if errors:
            print("\n".join(errors), file=sys.stderr)
            return 1
        stranded = stranded_rows(previous, rows, refused, positions)
        if stranded:
            # tracker #68: writing now would retire these register rows as "no longer present" while their line is
            # refused, leaving the approved words unregistered. How such a line is registered is for a person to
            # settle. tracker #211 (P3): a refused line where no live row would be retired does not stop the build;
            # it stays unregistered, as listed above.
            print(f"BUILD STOPPED: {len(stranded)} register rows would be retired at refused lines "
                  f"({', '.join(stranded)}); {REGISTER_PATH} not written", file=sys.stderr)
            return 1
        # tracker #214, review finding 1: never write over a register that breaks its history rules (checked above,
        # before the build), and never write one that would; a rebuild would carry a hand edit of an id or a retired
        # row forward and so make it pass.
        would = history_errors(rows, history, "in the rebuild", declared=declared)
        if would:
            print("\n".join(would), file=sys.stderr)
            print(f"BUILD STOPPED: {REGISTER_PATH} would break its history rules ({history_scope(history)}); "
                  f"{REGISTER_PATH} and {REFUSED_PATH} not written. {WOULD_REMEDY}", file=sys.stderr)
            return 1
        # tracker #219, #224: never write a register whose approved claims are new without a licence, or whose claims
        # approved at the base left without being accounted for.
        unlicensed = unlicensed_in_tree(root, history, rows)
        unretired = unretired_in_tree(root, history, retirements, rows)
        changed = changed_approvals_in_tree(root, history)
        if changed:
            print("\n".join(changed), file=sys.stderr)
            print(f"BUILD STOPPED: {len(changed)} rows of {APPROVALS_PATH} at the base are changed or gone; "
                  f"{REGISTER_PATH} and {REFUSED_PATH} not written", file=sys.stderr)
            return 1
        if unlicensed or unretired:
            print("\n".join(unlicensed + unretired), file=sys.stderr)
            print(f"BUILD STOPPED: {len(unlicensed)} approved claims of the rebuild are new since the base without a "
                  f"licence, and {len(unretired)} claims approved at the base left it without a declared retirement; "
                  f"{REGISTER_PATH} and {REFUSED_PATH} not written", file=sys.stderr)
            return 1
        ruled = ruled_retirement_lines(retirements, history.base_rows, Approvals.load(root).rows)
        if ruled:
            print("\n".join(ruled))
        (root / REGISTER_PATH).write_text(text, encoding="utf-8")
        (root / REFUSED_PATH).write_text(refused_text, encoding="utf-8")
        print(f"wrote {REGISTER_PATH}: {len(rows)} rows {counts(rows)}"
              + (f"; {len(refused)} refused entries stay unregistered" if refused else "")
              + (f"; {len(retirements.accepted)} rows retired under a declaration" if retirements.accepted else ""))
        print(f"wrote {REFUSED_PATH}: {len(refused)} refused entries, by their words"
              + (f"; {len(rewordings.accepted)} reworded under a declaration" if rewordings.accepted else ""))
        if new:
            # Written, so the commit's diff shows them; the checks fail on them until a person settles each.
            print("\n".join(new_refused_lines(new, known_how)))
            print(f"NOTE: {len(new)} refused entries are new; `make check`'s register checks fail until each is settled")
        return 0
    current = (root / REGISTER_PATH).read_text(encoding="utf-8") if (root / REGISTER_PATH).is_file() else ""
    # Recheck R2-5: when the register itself keeps the rules but its rebuild would not, `make pins` refuses, so the
    # check says that (and why) instead of naming `make pins` as the fix.
    would = [] if problems or current == text else history_errors(rows, history, "in the rebuild", declared=declared)
    if current != text and not problems and not would:
        # tracker #214: the register records derived positions (carrier lines), so an approved edit makes it stale
        # until it is rebuilt; `make pins` rebuilds it with the other generated files. Not said when the register
        # breaks its history rules, or its rebuild would: `make pins` refuses then, and the remedy below says what to do.
        errors.append(STALE_LINE)
    current_refused = (root / REFUSED_PATH).read_text(encoding="utf-8") if (root / REFUSED_PATH).is_file() else None
    if current_refused != refused_text and not problems and not would:
        errors.append(REFUSED_STALE_LINE)
    if problems:
        errors += problems + [HISTORY_REMEDY]
    if would:
        errors += [WOULD_LINE] + would + [WOULD_REMEDY]
    errors += rewordings.errors
    errors += retirements.errors
    errors += new_refused_lines(new, known_how)
    unlicensed = unlicensed_in_tree(root, history, previous, rows)
    unretired = unretired_in_tree(root, history, retirements, previous, rows)
    changed = changed_approvals_in_tree(root, history)
    errors += changed + unlicensed + unretired
    print(f"history rules: {history_scope(history)}")
    print(f"approvals rows at the base changed or gone: {len(changed)}")
    print(f"approved claims new since the base without a licence: {len(unlicensed)}")
    print(retirement_count_line(retirements, unretired))
    print(refused_count_line(len(refused), rewordings, new, known_how))
    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1
    print(f"PASS: claims register current: {len(rows)} rows {counts(rows)}")
    print("The register is an index. It does not establish that a claim is true.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
