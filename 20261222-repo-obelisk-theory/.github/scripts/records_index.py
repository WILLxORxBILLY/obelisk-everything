#!/usr/bin/env python3
"""Write records/runs/INDEX.md: one row per run folder (tracker #104, step 0 of the organization exercise; brought up to date 2026-11-13, tracker #211).

Read-only over records/runs/ except for the one file it writes (records/runs/INDEX.md).
Standard library only; runs under /usr/bin/python3 (3.9) or ~/.venvs/obelisk/bin/python.

The page has, in order: a count of the folders; "Start here" (START_HERE below, kept by hand); how a run folder is
laid out and how its write-ups are named (the names counted from the folders); a size profile of the files git
tracks in the run folders, by kind; one table per month with a row per folder; and the start list of 2026-10-29
(START_HERE_20261029), kept as history. The layout, naming and size-profile sections carry forward the hand-written
page of 2026-11-08 (commit 24e0655a), with every figure recomputed from the folders.

Each row: date (from the folder name) | slug | tracker numbers | kind | brief / RESULTS / review | other write-ups |
files | size | status.
- Tracker numbers: 'tracker #N' found in the folder's top-level Markdown files (brief, RESULTS,
  review and every other *.md directly in the folder). If a folder has none in that exact form,
  bare '#N' numbers are shown instead, marked '(pattern)'. The filing notes added on 2026-10-29
  by the organization exercise ("tracker #104 (organization exercise): ...", "(2026-10-29,
  tracker #104)", "status correction 2026-10-29, tracker #104") are not counted as '#104' for the folders they were added to; the other
  numbers on those lines still count as pattern numbers.
- Kind: from KIND below, seeded from archive/records/runs/20261029-organization/inventory/B-records-runs.md
  section 1.6, with the folders added since listed by hand on 2026-11-13 (tracker #211). Folders not listed
  are 'study' if they hold a RESULTS.md, else 'other'.
- brief / RESULTS / review: which of the three are present (any case, any of brief.md/BRIEF.md etc.).
- Other write-ups: the folder's other top-level Markdown files, by name (at most three, then a count).
- Files and size: the number and total size of the files git tracks in the folder (falls back to everything on
  disk if git cannot be asked); untracked files such as caches are not counted.
- Status: the word for the folder in records/runs/STATUS-WORDS.tsv (kept by hand), else 'unclassified'.

Because files and sizes count what git tracks, run this after the run folders are staged and before committing,
so the committed page matches the commit. tracker #214: the folders, the files read for tracker numbers and write-ups,
and the "(missing)" marks are git's tracked files too (staged files count), so an untracked folder or draft on disk
changes nothing and no clean copy is needed. `make pins` runs it; check_all.py runs `--check`.

Usage: python3 .github/scripts/records_index.py [--root <repo root>] [--check]
  --check  write nothing; exit 1 if INDEX.md is missing or differs from what would be written.
"""
from __future__ import annotations

import argparse
import collections
import os
import re
import subprocess
import sys
from pathlib import Path

DEFAULT_ROOT = Path(__file__).resolve().parents[2]

# Seed: inventory B section 1.6 ("Folders by kind"), written out folder by folder so the choice is explicit.
KIND = {}
for _kind, _slugs in {
    "protocol": "ratification-reader flow-protocol ident-protocol identifiability-scope real-motion-scope "
                "real-motion-scope-v2 protocol-repin first-real-check look-counting-rule",
    "packet": "schreiber-reading shadow-vs-minkowski pplx-triage members-or-rules measurement-from-a "
              "where-cells-go activation-speed attraction-map lean-proofs",
    "review-only": "20261023-research-packet-review 20261026-research-packet-review",
    "lean": "lean-cell-rules lean-week-facts lean-registration lean-drawings lean-heredity lean-admissibility "
            "lean-attraction lean-wedges",
    "ruling-application": "cell-integration carrier-integration theory-place-fix expression-residue "
                          "register-reconciliation drawings-in-play agent-tc l2-supplied-tc apply-tc026-027",
    "tooling": "research-contract software-housekeeping checker-scope contract-refresh-2 contract-refresh-tc025 "
               "check-all-lanes check-proofs-axioms axiom-report-gaps register-check register-guard",
    "advice": "meaning-lenses change-request-advice assumption-audit prior-art-scan2 prior-art-scan3 "
              "nlab-prior-art sources-flows sources-scout",
    "bookkeeping": "head-batch head-batch-2 head-batch-3 head-batch-4 head-batch-5 head-batch-6 head-batch-7 "
                   "head-batch-8 head-batch-9 head-batch-10 head-batch-11 lead-handover lead-handover-2 "
                   "head2-standdown merge-1 merge-2 merge-3 main-integration head-consolidated head-morning "
                   "ooda head-note lean-local-setup carry-forward-plan organization",
    "other": "height-measurement l2-recovery",
}.items():
    for _s in _slugs.split():
        KIND[_s] = _kind

# Added 2026-11-13 (tracker #211): the folders since 2026-10-29 whose kind is plain from what they hold, in the
# same kinds as the seed. A folder applying a change record is 'ruling-application'; one whose deliverable is a
# Lean module is 'lean'; merges, handovers and state notes are 'bookkeeping'; prior-art and method sweeps are
# 'advice'; check runs and check configuration are 'tooling'. The rest fall to 'study' or 'other' as before.
for _kind, _slugs in {
    "ruling-application": "clean-edition fifteen-october-wordings lean-cell-era nine-results angle-test-out "
                          "archive-envelope cylinder-invariant fixed-cells no-cylinder cell-pixel-expression "
                          "surface-rule-change",
    "lean": "cone-field departure-measures expressionspace gated-slide slide-law stale-factspace inside-to-outside "
            "thread-into-lean fold-in interior-dynamics lattice-and-law pixel-nodes two-part-state any-medium "
            "arrival-profile balanced-or-driven cone-flow cone-folds cone-lit-state cone-switch cone-with-stores "
            "continuous-time flow-existence keeps-time landing-kernel memory-divide out-and-back product-reply "
            "record-sharpenings rectangle-split reply-count round-the-axis shape-near-switch stores-round-the-axis "
            "the-wall theorist-check-intake wave-to-flow whole-system whole-system-runs arrival-share "
            "store-rest-rise lit-patch-rests",
    "bookkeeping": "merge-4 merge-5 merge-6 head-handover arkenos-context click-corrections notes-vault "
                   "seal session-accounting bookkeeping-fixes head-onboarding head-integration inventory "
                   "reconciliation dynamics-activation-placement order-and-watch untracked-provenance",
    "advice": "defense-prior-art placement-methods structure-methods surface-questions",
    "tooling": "link-disposition-checks check-configuration",
}.items():
    for _s in _slugs.split():
        KIND.setdefault(_s, _kind)

# "Start here", as of 2026-11-13 (agent-written, tracker #211), read from STATUS.md's top notices,
# 20261113-head-onboarding/BRIEF.md, 20261113-head-integration/INTEGRATION.md,
# 20261111-formal-edition/FORMAL-STATEMENT.md and theory/conjectures/README.md. It says where things are; it
# proposes nothing and adopts nothing. Each item: (target relative to records/runs/, label or None for the folder
# name, note). Update it by hand when the state moves.
START_HERE_AS_OF = "2026-11-13"
START_HERE = [
    ("Where things stand", [
        ("../../STATUS.md", "STATUS.md", "its top notices, newest first"),
        ("20261113-head-integration", None,
         "INTEGRATION.md, the latest merge (the #203 research pass with C-078), with the full Lean build clean "
         "(98 builds, 101 axiom reports, only the three standard axioms)"),
        ("20261113-head-onboarding", None,
         "BRIEF.md, the state at 2026-11-13 03:30Z, with the parked branches, the loose ends and the first checks to "
         "run; its dated note says `main` has moved since"),
        ("20261113-head-readiness", None,
         "READINESS.md, including a design for a test that could tell C-077 from the store-only laws; a design, "
         "not a run"),
    ]),
    ("The theory as it stands", [
        ("20261111-formal-edition", None,
         "FORMAL-STATEMENT.md, the theory in dependency order with the standing of every item, the choices the "
         "proofs rest on and what is not established; review.md, the reviews of the formal records"),
        ("../../theory/conjectures/README.md", "theory/conjectures/README.md",
         "the index of candidate records; C-040 to C-078 are proved in Lean under the assumptions each states, and "
         "none is adopted"),
        ("../../theory/CURRENT-POSITION.md", "theory/CURRENT-POSITION.md", "the approved text"),
        ("20261111-defense-prior-art", None, "PRIOR-ART.md, prior work by name; PANEL-BRIEF.md"),
    ]),
    ("The newest records", [
        ("20261113-lit-patch-rests", None, "C-078, a lit patch rests"),
        ("20261113-arrival-share", None, "C-077, a share that hears the arrival"),
        ("20261113-store-rest-rise", None, "C-076, a store that closes late"),
        ("20261113-cone-state-space", None, "the #203 research pass, five Lean modules with no candidate records"),
        ("20261112-margin-bridge", None, "MarginFacts, with no candidate record"),
    ]),
    ("Held", [
        ("20261113-surface-store-hooks", None, "PROPOSALS.md, where proposal A is held as a draft"),
        ("20261112-measurement-handover-intake", None,
         "LANGMUIR-SOURCE-CHECK.md, for the held note that Langmuir's law is the exception"),
    ]),
]
# Printed wording reworded 2026-11-13 (agent-written, tracker #212, review finding 8): the statement check's known
# failure is its refused lines, not tracker #48, which W-102 decides.
START_HERE_CLOSING = (
    "What is not established is listed in the last section of FORMAL-STATEMENT.md. The statement "
    "check fails, a known failure: it counts the refused lines as differences, by design "
    "(records/runs/20261113-register-sync/RESULTS.md). The 17 pointer rows H-001 to H-017 are kept as pointers on "
    "Will's pasted answer of 2026-11-13 (W-102, TC-042; tracker #48). Folders whose status in the table is "
    "'in force' hold the change records, Lean and tooling in force. The start list of 2026-10-29 is kept at the end of "
    "this page as history.")

# Inventory B section 3.2: the folders that still mattered going forward on 2026-10-29 (about 30), in its order.
# Kept as history since 2026-11-13 (tracker #211); rendered under "The start list of 2026-10-29".
START_HERE_20261029 = [
    ("Current state and decisions", [
        ("20261029-head2-standdown", "STATE.md, the latest state note"),
        ("20261029-real-text-close", "LESSON.md and QUEUE-CUT.md, the current decision list for queue items 6-41"),
        ("20261029-merge-3", "the latest merge"),
        ("20261029-head-note", "the latest note to Will"),
    ]),
    ("Latest science", [
        ("20261029-rival-dynamics", "the first synthetic loop and its precision figure"),
        ("20261029-predictions", "candidate predictions; two questions parked with Will"),
        ("20261028-direction-check-run", "the one real-text result, closed by W-049"),
        ("20261027-corpus-count", "the supply fact"),
    ]),
    ("Protocols", [
        ("20261024-flow-protocol", "v4 governs the test of record; v5 not in force"),
        ("20261024-ident-protocol", "v4 governs the test of record; v5 not in force; build_cache.py is the cache recipe"),
        ("20261022-ratification-reader", "the held reader protocol; D1-D7 still Will's"),
    ]),
    ("Results of record", [
        ("20261025-flow-test-rerun", "the motion test"),
        ("20261025-ident-test-v4", "the identifiability test"),
    ]),
    ("Ruling records", [
        ("20261022-what-occupies", "Will's 10-22 answers, the most-cited folder"),
        ("20261026-pictures-for-will", "QUESTIONS.md, the wording of W-031 to W-039"),
        ("20261022-schreiber-reading", "dialogue.md, the origin of the tent preference"),
    ]),
    ("Carrier changes in force", [
        ("20261026-carrier-integration", "TC-021"),
        ("20261027-theory-place-fix", "TC-022"),
        ("20261027-expression-residue", "TC-023"),
        ("20261027-register-reconciliation", "TC-024"),
        ("20261027-drawings-in-play", "TC-025"),
        ("20261029-agent-tc", "TC-026"),
        ("20261029-l2-supplied-tc", "TC-027"),
        ("20261029-apply-tc026-027", "TC-026/027 applied; the current pins"),
    ]),
    ("Lean of record (all cited by the claim map)", [
        ("20261022-lean-cell-rules", ""), ("20261024-lean-week-facts", ""), ("20261026-lean-registration", ""),
        ("20261027-lean-drawings", ""), ("20261027-lean-heredity", ""), ("20261027-lean-admissibility", ""),
        ("20261027-lean-attraction", ""), ("20261027-lean-wedges", ""),
    ]),
    ("Live code and tooling kept in run folders", [
        ("20261027-checker-scope", "the loader hook check_all.py uses"),
        ("20261028-step-classing", "the verdict code"),
        ("20261023-flow-tent-default", "_load.py"),
        ("20261027-register-guard", "the pins check_all enforces"),
        ("20261027-ident-test-v5", "work/sector_cache.json (untracked cache)"),
    ]),
]

# The size profile's rows (carried from the page of 2026-11-08): label, test on the file name.
PROFILE = [
    ("compressed per-trial data (`.gz`)", lambda n: n.endswith(".gz")),
    ("JSON intermediates (`.json`)", lambda n: n.endswith(".json")),
    ("JSONL records (`.jsonl`)", lambda n: n.endswith(".jsonl")),
    ("plain text (`.txt`)", lambda n: n.endswith(".txt")),
    ("logs (`.log`)", lambda n: n.endswith(".log")),
    ("**markdown (the argument)** (`.md`)", lambda n: n.endswith(".md")),
    ("Python, the scripts that produced each result (`.py`)", lambda n: n.endswith(".py")),
    ("everything else", lambda n: True),
]
NAMING_MIN_FOLDERS = 3
WRITEUPS_SHOWN = 3

FOLDER_RE = re.compile(r"^(\d{8})-(.+)$")
TRACKER_RE = re.compile(r"tracker #(\d+)", re.IGNORECASE)
BARE_RE = re.compile(r"(?<![\w&])#(\d{1,3})\b")
FILING_NOTE_RE = re.compile(r"tracker #104 \(organization exercise\)|\(2026-10-29, tracker #104\)|status correction 2026-10-29, tracker #104",
                            re.IGNORECASE)
MAX_ISSUE = 999
MONTHS = {"01": "January", "02": "February", "03": "March", "04": "April", "05": "May", "06": "June", "07": "July",
          "08": "August", "09": "September", "10": "October", "11": "November", "12": "December"}


def kind_of(folder: str, has_results: bool) -> str:
    slug = FOLDER_RE.match(folder).group(2)
    for key in (folder, slug):
        if key in KIND:
            return KIND[key]
    return "study" if has_results else "other"


def numbers(folder_path: Path, folder: str, names=None):
    """``names``: the folder's top-level file names to read (tracker #214: the tracked ones); default, the disk's."""
    exact, bare = collections.Counter(), collections.Counter()
    own_104 = folder in ("20261029-organization", "20261029-head2-standdown")
    markdown = (sorted(folder_path / n for n in names if n.endswith(".md")) if names is not None
                else sorted(folder_path.glob("*.md")))
    for md in markdown:
        try:
            text = md.read_text(encoding="utf-8", errors="replace")
        except OSError:
            continue
        for line in text.splitlines():
            if FILING_NOTE_RE.search(line) and not own_104:
                line = FILING_NOTE_RE.sub("", line)
                bare.update(int(n) for n in BARE_RE.findall(line))
                continue
            found = [int(n) for n in TRACKER_RE.findall(line)]
            exact.update(found)
            bare.update(int(n) for n in BARE_RE.findall(TRACKER_RE.sub("", line)))
    exact = {n: c for n, c in exact.items() if 0 < n <= MAX_ISSUE}
    bare = {n: c for n, c in bare.items() if 0 < n <= MAX_ISSUE}
    if exact:
        top = sorted(exact, key=lambda n: (-exact[n], n))[:6]
        more = len(exact) - len(top)
        return ", ".join("#%d" % n for n in sorted(top)) + (" +%d more" % more if more > 0 else "")
    if bare:
        top = sorted(bare, key=lambda n: (-bare[n], n))[:4]
        return ", ".join("#%d" % n for n in sorted(top)) + " (pattern)"
    return "none"


def top_markdown(names):
    """Names of the Markdown files directly in the folder, sorted (``names``: the folder's top-level file names)."""
    return sorted(n for n in names if n.lower().endswith(".md"))


def present(names):
    lowered = {n.lower() for n in names}
    has = lambda stem: any(n == stem + ".md" for n in lowered)
    return has("brief"), has("results"), has("review")


def other_writeups(md_names) -> str:
    rest = [n for n in md_names if n.lower() not in ("brief.md", "results.md", "review.md")]
    if not rest:
        return "—"
    shown = ", ".join(rest[:WRITEUPS_SHOWN])
    return shown + (" +%d more" % (len(rest) - WRITEUPS_SHOWN) if len(rest) > WRITEUPS_SHOWN else "")


def tracked_paths(root: Path):
    """Every path git tracks (the index, so staged files count), relative to root; None if git cannot be asked."""
    try:
        listing = subprocess.run(["git", "-C", str(root), "ls-files", "-z"],
                                 capture_output=True, check=True).stdout.decode("utf-8", "replace")
    except (OSError, subprocess.CalledProcessError):
        return None
    return {name for name in listing.split("\0") if name}


def tracked_files(root: Path, runs: Path, tracked):
    """{folder: [(name relative to the folder, size)]} for the run folders and the files git tracks in them.

    tracker #214: the folders are the ones git tracks a file in, so an untracked folder on disk is not listed and the
    page is the same in any clone of the commit. If git cannot be asked (``tracked`` is None), every folder and file
    on disk is listed instead, as before."""
    if tracked is None:
        folders = sorted(p.name for p in runs.iterdir() if p.is_dir() and FOLDER_RE.match(p.name))
        return {f: [(p.relative_to(runs / f).as_posix(), p.stat().st_size)
                    for p in sorted((runs / f).rglob("*")) if p.is_file()] for f in folders}
    prefix = runs.relative_to(root).as_posix() + "/"
    out = {}
    for name in sorted(tracked):
        if not name.startswith(prefix):
            continue
        parts = name[len(prefix):].split("/", 1)
        if len(parts) == 2 and FOLDER_RE.match(parts[0]) and (root / name).is_file():
            out.setdefault(parts[0], []).append((parts[1], (root / name).stat().st_size))
    return dict(sorted(out.items()))


def human(n: int) -> str:
    for unit in ("B", "KB", "MB", "GB"):
        if n < 1024 or unit == "GB":
            return ("%d %s" % (n, unit)) if unit == "B" else ("%.1f %s" % (n, unit))
        n /= 1024.0


def status_words(path: Path):
    words = {}
    if path.is_file():
        for line in path.read_text(encoding="utf-8").splitlines():
            if not line.strip() or line.startswith("#"):
                continue
            parts = line.split("\t")
            if parts[0] == "folder":
                continue
            words[parts[0].strip()] = (parts[1].strip() if len(parts) > 1 else "", parts[2].strip() if len(parts) > 2 else "")
    return words


def exists(root: Path, runs: Path, target: str, tracked) -> bool:
    """tracker #214: a link target exists when git tracks it (or a file under it); on disk only if git cannot say."""
    if tracked is None:
        return (runs / target).exists()
    rel = os.path.normpath(os.path.join(runs.relative_to(root).as_posix(), target)).replace(os.sep, "/")
    return rel in tracked or any(t.startswith(rel + "/") for t in tracked)


def link(runs: Path, target: str, label=None, root=None, tracked=None) -> str:
    is_folder = "/" not in target
    href = target + "/" if is_folder else target
    found = exists(root, runs, target, tracked) if root is not None else (runs / target).exists()
    mark = "" if found else " (missing)"
    return "[%s](%s)%s" % (label or target, href, mark)


def build(root: Path) -> str:
    runs = root / "records" / "runs"
    words = status_words(runs / "STATUS-WORDS.tsv")
    tracked = tracked_paths(root)
    files = tracked_files(root, runs, tracked)
    folders = list(files)
    rows, counts = collections.OrderedDict(), collections.Counter()
    naming, no_md = collections.Counter(), []
    profile = [0] * len(PROFILE)
    for f in folders:
        fp = runs / f
        names = [n for n, _ in files[f] if "/" not in n]  # tracker #214: the folder's own tracked files
        b, r, v = present(names)
        md = top_markdown(names)
        naming.update(md)
        if not md:
            no_md.append(f)
        for name, size in files[f]:
            base = name.rsplit("/", 1)[-1].lower()
            profile[next(i for i, (_, test) in enumerate(PROFILE) if test(base))] += size
        date = FOLDER_RE.match(f).group(1)
        status = words.get(f, ("unclassified", ""))[0] or "unclassified"
        counts[status.split(" by ")[0]] += 1
        rows.setdefault(date[:6], []).append("| %s-%s-%s | [%s](%s/) | %s | %s | %s | %s | %d | %s | %s |" % (
            date[:4], date[4:6], date[6:], FOLDER_RE.match(f).group(2), f, numbers(fp, f, names), kind_of(f, r),
            " / ".join(x if ok else "—" for x, ok in (("brief", b), ("RESULTS", r), ("review", v))),
            other_writeups(md), len(files[f]), human(sum(s for _, s in files[f])), status))
    total = sum(profile)
    md_bytes = profile[[label for label, _ in PROFILE].index("**markdown (the argument)** (`.md`)")]
    txt_bytes = profile[[label for label, _ in PROFILE].index("plain text (`.txt`)")]
    out = ["# Run records index",
           "",
           "tracker #104; brought up to date 2026-11-13, tracker #211. Generated by `.github/scripts/records_index.py`; "
           "do not edit by hand. Status words come from the hand-kept `STATUS-WORDS.tsv` in this folder; "
           "kinds and the \"Start here\" list from the mappings inside the script (kinds seeded from the organization "
           "exercise's inventory B, section 1.6). The sections on layout, naming and size carry forward the hand-written "
           "page of 2026-11-08 (commit `24e0655a`), with every figure recomputed.",
           "",
           "**%d runs.** %d of them have at least one Markdown file at the top level%s." % (
               len(folders), len(folders) - len(no_md),
               ("; %s %s none (%s)" % (len(no_md), "has" if len(no_md) == 1 else "have",
                                       ", ".join("[%s](%s/)" % (f, f) for f in no_md))) if no_md else ""),
           "",
           "## Start here",
           "",
           "As of %s (agent-written). Read from the top notices of `STATUS.md`, the onboarding brief, the integration "
           "record, the formal statement and the index of candidate records. It says where things are; it proposes "
           "nothing and adopts nothing." % START_HERE_AS_OF,
           ""]
    for heading, items in START_HERE:
        out.append("- **%s.** %s" % (heading, "; ".join(
            "%s: %s" % (link(runs, target, label, root, tracked), note) for target, label, note in items)))
    out += ["", START_HERE_CLOSING,
            "",
            "## How a run folder is laid out",
            "",
            "A run folder holds one investigation: the write-up, the scripts that produced it, and often its data. "
            "[README.md](README.md) in this folder gives the layout: `brief.md` is the lead's brief, `RESULTS.md` the "
            "owner's account of what was done, what it establishes, what it does not and how to reproduce it, and "
            "`review.md` the reviewer's verdict; the other files are the data, logs, scripts and figures the results cite.",
            "",
            "Write-ups are not uniformly named. The top-level Markdown names used by %d or more folders, with the number "
            "of folders: %s. Other names occur in fewer folders; the table's \"Other write-ups\" column lists each "
            "folder's." % (NAMING_MIN_FOLDERS, ", ".join(
                "`%s` (%d)" % (n, c) for n, c in sorted(naming.items(), key=lambda x: (-x[1], x[0]))
                if c >= NAMING_MIN_FOLDERS)),
            "",
            "## Size profile",
            "",
            "The files git tracks in the run folders, by kind of file:",
            "",
            "| component | size |",
            "|---|---|"]
    out += ["| %s | %s |" % (label, human(size)) for (label, _), size in zip(PROFILE, profile)]
    out += ["| **total** | **%s** |" % human(total),
            "",
            "Markdown is %s of the %s; with the plain-text outputs, %s. The remainder is the data the runs produced, kept so "
            "results can be re-derived and checked rather than merely asserted. The page of 2026-11-08 gave 301 MB for "
            "131 folders without stating its basis; the figures here count only what git tracks, so any clone gives the "
            "same." % (human(md_bytes), human(total), human(md_bytes + txt_bytes)),
            "",
            "## Every folder",
            "",
            "%d folders. Status counts: %s." % (len(folders), ", ".join("%s %d" % (k, counts[k]) for k in sorted(counts))),
            "",
            "Tracker numbers are those written as `tracker #N` in the folder's top-level Markdown files; "
            "'(pattern)' means only bare `#N` numbers were found. Files and size count what git tracks.",
            ""]
    for month, month_rows in rows.items():
        out += ["### %s %s (%d folders)" % (MONTHS.get(month[4:], month[4:]), month[:4], len(month_rows)),
                "",
                "| Date | Folder | Tracker | Kind | brief / RESULTS / review | Other write-ups | Files | Size | Status |",
                "|---|---|---|---|---|---|---|---|---|"]
        out += month_rows
        out.append("")
    out += ["## The start list of 2026-10-29 (history)",
            "",
            "The folders that still mattered going forward on 2026-10-29 (inventory B, section 3.2), kept as they were "
            "listed. All of them are in `archive/records/runs/` since 2026-11-15 and none is current.",
            ""]
    for heading, items in START_HERE_20261029:
        cells = []
        for f, note in items:
            # The October folders are in archive/ since 2026-11-15 (archive/README.md).
            cells.append("[%s](../../archive/records/runs/%s/)%s" % (f, f, (": " + note) if note else ""))
        out.append("- **%s.** %s" % (heading, "; ".join(cells)))
    return "\n".join(out) + "\n"


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--root", type=Path, default=DEFAULT_ROOT)
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args(argv)
    root = a.root.resolve()
    text = build(root)
    target = root / "records" / "runs" / "INDEX.md"
    if a.check:
        same = target.is_file() and target.read_text(encoding="utf-8") == text
        # tracker #214: the failure names the one command that regenerates it.
        print("INDEX.md up to date" if same else "records/runs/INDEX.md missing or out of date: run `make pins`")
        return 0 if same else 1
    target.write_text(text, encoding="utf-8")
    print("wrote %s (%d lines)" % (target, text.count("\n")))
    return 0


if __name__ == "__main__":
    sys.exit(main())
