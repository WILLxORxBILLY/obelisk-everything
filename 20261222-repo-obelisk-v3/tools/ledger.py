#!/usr/bin/env python3
"""One line per thing the program has established, with its tags and where it lives.

    python3 tools/ledger.py build              # regenerate (check.py runs this)
    python3 tools/ledger.py search floor       # find entries by words in id, title, path or tags
    python3 tools/ledger.py search --tag reach:none --tag standing:proved-theorem
    python3 tools/ledger.py show theory/acquisition/negative-eigenvalue-floor.md

Generated, never hand-edited, and local only (`inbox/ledger/`, gitignored), like `inbox/will-said/`.
The tags are read from the tracked files themselves:

  standing:<value>   a theory note's `status`, a lab run's `status`, a canon entry's `status`,
                     or `ceiling` for a row of theory/DEAD_ENDS.md
  verdict:<value>    a lab run's verdict
  layer:<value>      a theory note's layer; `track:<value>` for a lab run
  lean:yes|no        the note cites a file under lean/
  lab:yes|no         a lab run cites the note, or the note cites a lab run
  reach:<where>      who already points at it: canon, engine, agents (AGENTS.md / skills), theory, lab.
                     `reach:none` means nothing outside itself refers to it yet.

Outputs: `inbox/ledger/ledger.jsonl` (every entry) and `inbox/ledger/ESTABLISHED.md` (the short page
agents read at session start). To change a tag, change the source file; then rebuild.
"""
from __future__ import annotations

import datetime as dt
import json
import re
import sys
from pathlib import Path
from typing import Dict, List, Optional

sys.path.insert(0, str(Path(__file__).resolve().parent))
from will_said import main_checkout  # noqa: E402

REPO = Path(__file__).resolve().parent.parent
OUT = main_checkout() / "inbox" / "ledger"
TEXT_EXT = {".md", ".py", ".lean", ".json", ".jsonl", ".js", ".mjs", ".html", ".toml"}
SKIP = {".git", ".lake", "__pycache__", ".venv", "node_modules", ".letta", ".arkenos", ".optimus", ".pixi",
        "inbox", ".claude", ".cursor"}


def frontmatter(text: str) -> Dict[str, object]:
    if not text.startswith("---"):
        return {}
    end = text.find("\n---", 3)
    if end < 0:
        return {}
    out: Dict[str, object] = {}
    key: Optional[str] = None
    for line in text[3:end].splitlines():
        m = re.match(r"^([A-Za-z_]+):\s*(.*)$", line)
        if m:
            key = m.group(1)
            val = m.group(2).strip()
            out[key] = val.strip("\"'") if val else []
        elif key and line.strip().startswith("- ") and isinstance(out.get(key), list):
            out[key].append(line.strip()[2:].strip().strip("\"'"))  # type: ignore[union-attr]
    return out


def corpus() -> Dict[str, str]:
    """Tracked-style text files by repo-relative path, for reference scanning."""
    files: Dict[str, str] = {}
    for p in REPO.rglob("*"):
        if not p.is_file() or p.suffix not in TEXT_EXT:
            continue
        rel = p.relative_to(REPO)
        if any(part in SKIP for part in rel.parts) or rel.name == "INDEX.md":
            continue
        try:
            if p.stat().st_size > 2 * 1024 * 1024:
                continue
            files[rel.as_posix()] = p.read_text(errors="ignore")
        except OSError:
            continue
    return files


def reach_of(needles: List[str], own: str, files: Dict[str, str]) -> List[str]:
    hit = set()
    for path, text in files.items():
        if path == own or not any(n in text for n in needles):
            continue
        top = path.split("/", 1)[0]
        if top == "canon":
            hit.add("canon")
        elif top == "engine":
            hit.add("engine")
        elif top in ("AGENTS.md", ".agents") or path.endswith("/AGENTS.md"):
            hit.add("agents")
        elif top in ("theory", "lean"):
            hit.add("theory")
        elif top == "lab":
            hit.add("lab")
        elif top == "reviews" or top == "reports":
            hit.add("reviews")
    return sorted(hit) or ["none"]


def build(quiet: bool = False) -> int:
    files = corpus()
    entries: List[dict] = []

    for path, text in sorted(files.items()):
        if not (path.startswith("theory/") and path.endswith(".md")) or path.endswith("AGENTS.md"):
            continue
        fm = frontmatter(text)
        if "status" not in fm:
            continue
        srcs = fm.get("sources") if isinstance(fm.get("sources"), list) else []
        cites_lean = any(str(s).startswith("lean/") for s in srcs) or "](../../lean/" in text or "lean/" in text
        cites_lab = any(str(s).startswith("lab/") for s in srcs) or "lab/" in text
        stem = Path(path).name
        reach = reach_of([path, stem], path, files)
        tags = [f"standing:{fm['status']}", f"layer:{fm.get('layer', '?')}",
                f"lean:{'yes' if cites_lean else 'no'}",
                f"lab:{'yes' if cites_lab or 'lab' in reach else 'no'}"] + [f"reach:{r}" for r in reach]
        for c in fm.get("breaks_ceilings") or []:
            if isinstance(c, str) and c:
                tags.append(f"breaks:{c}")
        entries.append({"id": path, "kind": "theory", "title": fm.get("title", stem), "path": path, "tags": tags})

    for path, text in sorted(files.items()):
        m = re.match(r"^lab/(?:_invalid/)?([^/]+)/manifest\.json$", path)
        if not m:
            continue
        try:
            man = json.loads(text)
        except ValueError:
            continue
        slug = str(Path(path).parent)
        verdict = man.get("verdict")
        verdict = verdict if isinstance(verdict, str) and len(verdict) <= 12 else "text"
        reach = reach_of([slug + "/", slug + ")", slug + "`"], path, {k: v for k, v in files.items()
                                                                     if not k.startswith(slug + "/")})
        tags = [f"standing:{man.get('status', 'explore')}", f"verdict:{verdict}",
                f"track:{man.get('track', '?')}", f"replay:{'yes' if man.get('replay_html') else 'no'}"]
        tags += [f"reach:{r}" for r in reach]
        entries.append({"id": slug, "kind": "lab", "title": man.get("title", m.group(1)), "path": slug, "tags": tags})

    canon_log = files.get("canon/rulings.jsonl", "")
    canon_docs = {k: v for k, v in files.items() if k.startswith("canon/") and k.endswith(".md")}
    for line in canon_log.splitlines():
        try:
            o = json.loads(line)
        except ValueError:
            continue
        rid = o.get("id", "")
        cited = sorted(Path(k).stem for k, v in canon_docs.items() if f"[{rid}]" in v)
        reach = reach_of([f"[{rid}]", f"`{rid}`", f"#{rid}"], "canon/rulings.jsonl", files)
        tags = [f"standing:{o.get('status', '?')}"] + [f"cited-in:{c}" for c in cited] + [f"reach:{r}" for r in reach]
        for k in ("refines", "supersedes", "superseded_by"):
            if o.get(k):
                tags.append(f"{k}:{str(o[k])[:40]}")
        entries.append({"id": rid, "kind": "canon", "title": o.get("topic", ""), "path": "canon/rulings.jsonl",
                        "date": str(o.get("date_utc", ""))[:10], "tags": tags})

    for line in files.get("theory/DEAD_ENDS.md", "").splitlines():
        m = re.match(r"^\| `([a-z0-9][a-z0-9-]+)` \| (.*?) \|", line)
        if m:
            cid = m.group(1)
            reach = reach_of([cid], "theory/DEAD_ENDS.md", files)
            entries.append({"id": cid, "kind": "ceiling", "title": re.sub(r"[*`]", "", m.group(2))[:140],
                            "path": "theory/DEAD_ENDS.md", "tags": ["standing:ceiling"] + [f"reach:{r}" for r in reach]})

    OUT.mkdir(parents=True, exist_ok=True)
    body = "".join(json.dumps(e, ensure_ascii=False) + "\n" for e in entries)
    led = OUT / "ledger.jsonl"
    if not led.exists() or led.read_text() != body:
        led.write_text(body)
    page = render(entries)
    est = OUT / "ESTABLISHED.md"
    if not est.exists() or strip_stamp(est.read_text()) != strip_stamp(page):
        est.write_text(page)
    if not quiet:
        print(f"ledger: {len(entries)} entries -> {OUT}")
    return len(entries)


def strip_stamp(s: str) -> str:
    return re.sub(r"^Generated .*$", "", s, flags=re.M)


def has(e: dict, tag: str) -> bool:
    return tag in e["tags"]


def val(e: dict, prefix: str) -> str:
    for t in e["tags"]:
        if t.startswith(prefix + ":"):
            return t.split(":", 1)[1]
    return ""


def render(entries: List[dict]) -> str:
    th = [e for e in entries if e["kind"] == "theory"]
    lab = [e for e in entries if e["kind"] == "lab"]
    can = [e for e in entries if e["kind"] == "canon"]
    cei = [e for e in entries if e["kind"] == "ceiling"]

    def count(group: List[dict], prefix: str) -> str:
        c: Dict[str, int] = {}
        for e in group:
            c[val(e, prefix)] = c.get(val(e, prefix), 0) + 1
        return ", ".join(f"`{k}` {v}" for k, v in sorted(c.items(), key=lambda kv: -kv[1]))

    L = ["# What the program has established",
         "",
         f"Generated {dt.date.today().isoformat()} by `python3 tools/ledger.py build` from the tracked files. Local only; "
         "not canon. Full list: `inbox/ledger/ledger.jsonl`; find anything with "
         "`python3 tools/ledger.py search <words>`.",
         "",
         "Read this before starting work, so you build on what exists.",
         "",
         "## Counts",
         "",
         f"- Theory notes ({len(th)}): {count(th, 'standing')}",
         f"- Lab runs ({len(lab)}): {count(lab, 'standing')}; verdicts {count(lab, 'verdict')}",
         f"- Canon entries ({len(can)}): {count(can, 'standing')}",
         f"- Registered ceilings ({len(cei)})",
         ""]

    in_canon = [e for e in th if has(e, "reach:canon")]
    L += ["## Theory that canon already points at", ""]
    L += [f"- [{e['title']}](../../{e['path']}) · `{val(e, 'standing')}`" for e in in_canon] or ["- none"]

    eng = [e for e in th if has(e, "reach:engine") and not has(e, "reach:canon")]
    L += ["", "## Theory the engine points at (not canon)", ""]
    L += [f"- [{e['title']}](../../{e['path']}) · `{val(e, 'standing')}`" for e in eng] or ["- none"]

    stuck = [e for e in th if val(e, "standing") == "proved-theorem"
             and not has(e, "reach:canon") and not has(e, "reach:engine") and not has(e, "reach:agents")]
    L += ["", f"## Finished theory that nothing downstream points at ({len(stuck)})", "",
          "Status says finished; neither canon, the engine nor any AGENTS file refers to it. These are the "
          "candidates to push.", ""]
    for layer in sorted({val(e, "layer") for e in stuck}):
        group = [e for e in stuck if val(e, "layer") == layer]
        L.append(f"**{layer}** ({len(group)})")
        L += [f"- [{e['title']}](../../{e['path']}) · lean `{val(e, 'lean')}` · lab `{val(e, 'lab')}`" for e in group]
        L.append("")

    L += ["## Lab runs", ""]
    L += [f"- [{e['title']}](../../{e['path']}) · `{val(e, 'standing')}` · `{val(e, 'verdict')}` · replay `{val(e, 'replay')}`"
          for e in lab]

    recent = sorted(can, key=lambda e: e.get("date", ""))[-10:]
    L += ["", "## Latest canon entries", ""]
    L += [f"- `{e['id']}` {e.get('date', '')} · {e['title']} · `{val(e, 'standing')}`"
          + (f" · cited in {', '.join(t.split(':', 1)[1] for t in e['tags'] if t.startswith('cited-in:'))}"
             if any(t.startswith('cited-in:') for t in e['tags']) else " · cited in no canon file")
          for e in reversed(recent)]

    L += ["", "## Ceilings (settled negatives; do not walk these again)", ""]
    L += [f"- `{e['id']}`: {e['title']}" for e in cei]
    return "\n".join(L) + "\n"


def load() -> List[dict]:
    p = OUT / "ledger.jsonl"
    if not p.exists():
        build(quiet=True)
    return [json.loads(line) for line in p.read_text().splitlines() if line.strip()]


def main(argv: List[str]) -> int:
    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__)
        return 0
    cmd, rest = argv[0], argv[1:]
    if cmd == "build":
        build(quiet="--quiet" in rest)
        return 0
    if cmd in ("search", "show"):
        build(quiet=True)
        tags, words = [], []
        it = iter(rest)
        for a in it:
            if a == "--tag":
                tags.append(next(it, ""))
            else:
                words.append(a.lower())
        n = 0
        for e in load():
            hay = " ".join([e["id"], str(e["title"]), e["path"], " ".join(e["tags"])]).lower()
            if all(w in hay for w in words) and all(t in e["tags"] for t in tags):
                n += 1
                print(f"{e['kind']:8s}{e['id']}\n        {e['title']}\n        {' '.join(e['tags'])}")
        print(f"\n{n} entries")
        return 0
    sys.exit(f"ledger: unknown command {cmd!r}")


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
