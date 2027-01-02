#!/usr/bin/env python3
"""Will's own words, verbatim and searchable, from every agent tool's transcripts.

    python3 tools/will_said.py harvest                 # refresh the archive (incremental; check.py runs this)
    python3 tools/will_said.py search A --word         # every message where Will used the token A
    python3 tools/will_said.py search A --word --sessions          # which sessions, how many hits each
    python3 tools/will_said.py search "A cone" --since 2026-11-20 --context 2

This is a retrieval aid for when an agent is unsure what Will meant. It is not canon.
A quote here never overrides `canon/` or `canon/rulings.jsonl`; only a ruling Will
ratifies changes technical meaning. Quote the hit back to Will with its date and
session when it matters.

Sources (only Will-typed messages are kept; subagent prompts, tool output, injected
context, cross-session relays, and agent-to-agent threads are skipped):
  claude   ~/.claude/projects/*obelisk*/<session>.jsonl
  codex    ~/.codex/sessions/**.jsonl whose cwd contains "obelisk"
  cursor   ~/.cursor/projects/*obelisk*/agent-transcripts/**.jsonl
  arkenos  ~/Library/Application Support/arkenOS/agent/sessions/*/<ts>_chat_v4_<n>_<n>.jsonl

Archive: <main checkout>/inbox/will-said/YYYY-MM-DD.jsonl (gitignored, local only).
Parse cache: ~/.cache/obelisk-will-said/state.json.
"""
from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import os
import re
import subprocess
import sys
from pathlib import Path
from typing import Dict, Iterable, Iterator, List, Optional, Tuple

HOME = Path.home()
MAX_TEXT = 20000
PART_BYTES = 1_500_000  # stay well under check.py's 2 MB per-file limit  # per stored message; full text stays in the source transcript (path recorded)
CACHE = HOME / ".cache" / "obelisk-will-said" / "state.json"
CACHE_VERSION = 2


def main_checkout() -> Path:
    """The shared main checkout, even when run from a worktree (archive is gitignored there)."""
    here = Path(__file__).resolve().parent.parent
    try:
        common = subprocess.run(
            ["git", "rev-parse", "--path-format=absolute", "--git-common-dir"],
            cwd=here, capture_output=True, text=True, timeout=10,
        ).stdout.strip()
        if common:
            return Path(common).parent
    except Exception:
        pass
    return here


ARCHIVE = main_checkout() / "inbox" / "will-said"

# ---------------------------------------------------------------- filters

SKIP_PREFIXES = (
    "<", "# AGENTS.md", "Retained source order", "Another Claude session sent a message",
    "[Request interrupted", "Caveat:", "This session is being continued",
)
SKIP_RE = re.compile(r"^\[\d+\] (assistant|tool|user)\b")
CURSOR_QUERY = re.compile(r"<user_query>\s*(.*?)\s*</user_query>", re.S)
CURSOR_TS = re.compile(r"<timestamp>(.*?)</timestamp>")
ARKEN_CHAT = re.compile(r"_chat_v4_\d+_\d+\.jsonl$")


def keep(text: str) -> bool:
    t = text.strip()
    if t.startswith("<!-- reply"):
        # A quote-reply typed by Will in the desktop app: it opens with this marker and a
        # quoted block, then his own words. The blanket "<" skip below used to drop these.
        return True
    return bool(t) and not t.startswith(SKIP_PREFIXES) and not SKIP_RE.match(t)


def _content_texts(c) -> List[str]:
    if isinstance(c, str):
        return [c]
    out = []
    if isinstance(c, list):
        for x in c:
            if isinstance(x, dict) and x.get("type") in ("text", "input_text"):
                out.append(x.get("text", ""))
    return out


# ---------------------------------------------------------------- parsers
# Each yields (timestamp_iso, text) for Will-typed messages, and sets meta["cwd"].

def parse_claude(p: Path, meta: dict) -> Iterator[Tuple[str, str]]:
    for line in p.open(errors="ignore"):
        try:
            o = json.loads(line)
        except ValueError:
            continue
        if o.get("cwd") and "cwd" not in meta:
            meta["cwd"] = o["cwd"]
        if o.get("type") == "ai-title" or "aiTitle" in o:
            meta["title"] = o.get("aiTitle") or meta.get("title")
        if o.get("type") == "summary" and o.get("summary"):
            meta.setdefault("title", o["summary"])
        if o.get("type") != "user" or o.get("isMeta") or o.get("isSidechain") or o.get("toolUseResult"):
            continue
        msg = o.get("message")
        if not isinstance(msg, dict):
            continue
        for t in _content_texts(msg.get("content")):
            if keep(t):
                yield o.get("timestamp", ""), t


def parse_codex(p: Path, meta: dict) -> Iterator[Tuple[str, str]]:
    for i, line in enumerate(p.open(errors="ignore")):
        try:
            o = json.loads(line)
        except ValueError:
            continue
        pl = o.get("payload") if isinstance(o.get("payload"), dict) else {}
        if o.get("type") == "session_meta":
            meta["cwd"] = pl.get("cwd", "")
            src = pl.get("source")
            if "obelisk" not in meta["cwd"] or (isinstance(src, dict) and "subagent" in src) \
                    or pl.get("thread_source") not in (None, "user"):
                return
            continue
        if i == 0 and "obelisk" not in json.dumps(o):
            return
        if o.get("type") == "response_item" and pl.get("type") == "message" and pl.get("role") == "user":
            for t in _content_texts(pl.get("content")):
                if keep(t):
                    yield o.get("timestamp", ""), t


def parse_cursor(p: Path, meta: dict) -> Iterator[Tuple[str, str]]:
    meta["cwd"] = "/" + p.parts[p.parts.index("projects") + 1].replace("-", "/", 3)
    fallback = dt.datetime.fromtimestamp(p.stat().st_mtime).isoformat()
    for line in p.open(errors="ignore"):
        try:
            o = json.loads(line)
        except ValueError:
            continue
        if o.get("role") != "user":
            continue
        for t in _content_texts((o.get("message") or {}).get("content")):
            q = CURSOR_QUERY.search(t)
            if not q:
                continue
            ts = fallback
            m = CURSOR_TS.search(t)
            if m:
                try:
                    local = dt.datetime.strptime(re.sub(r"\s*\(UTC.*\)", "", m.group(1)),
                                                 "%A, %b %d, %Y, %I:%M %p")
                    off = re.search(r"UTC([+-]\d+)", m.group(1))
                    hours = int(off.group(1)) if off else 0
                    ts = (local - dt.timedelta(hours=hours)).isoformat() + "Z"
                except ValueError:
                    pass
            if keep(q.group(1)):
                yield ts, q.group(1)


def parse_arkenos(p: Path, meta: dict) -> Iterator[Tuple[str, str]]:
    for line in p.open(errors="ignore"):
        try:
            o = json.loads(line)
        except ValueError:
            continue
        if o.get("type") == "session":
            meta["cwd"] = o.get("cwd", "")
        elif o.get("type") == "session_info" and o.get("name"):
            meta["title"] = o["name"]
        m = o.get("message")
        if o.get("type") == "message" and isinstance(m, dict) and m.get("role") == "user":
            for t in _content_texts(m.get("content")):
                if keep(t):
                    yield o.get("timestamp", ""), t


def sources() -> Iterator[Tuple[str, Path]]:
    cl = HOME / ".claude" / "projects"
    if cl.is_dir():
        for d in cl.iterdir():
            if "obelisk" in d.name and d.is_dir():
                for f in d.glob("*.jsonl"):  # top level only: subagents/ are agent prompts
                    yield "claude", f
    cx = HOME / ".codex" / "sessions"
    if cx.is_dir():
        for f in cx.rglob("*.jsonl"):
            yield "codex", f
    cu = HOME / ".cursor" / "projects"
    if cu.is_dir():
        for d in cu.iterdir():
            if "obelisk" in d.name.lower():
                for f in (d / "agent-transcripts").rglob("*.jsonl"):
                    if "subagents" not in f.parts:
                        yield "cursor", f
    ak = HOME / "Library" / "Application Support" / "arkenOS" / "agent" / "sessions"
    if ak.is_dir():
        for f in ak.rglob("*.jsonl"):
            if ARKEN_CHAT.search(f.name):
                yield "arkenos", f


PARSERS = {"claude": parse_claude, "codex": parse_codex, "cursor": parse_cursor, "arkenos": parse_arkenos}

# ---------------------------------------------------------------- harvest

def _session_id(tool: str, p: Path) -> str:
    stem = p.stem
    if tool == "codex":
        stem = stem[-36:]
    elif tool == "arkenos":
        stem = stem.split("_chat_v4_")[-1]
    return stem


def harvest(quiet: bool = False) -> Tuple[int, int]:
    try:
        state = json.loads(CACHE.read_text())
        if state.get("v") != CACHE_VERSION:
            state = {}
    except (OSError, ValueError):
        state = {}
    files: Dict[str, dict] = state.get("files", {})
    seen = set()
    reparsed = 0
    for tool, p in sources():
        key = str(p)
        seen.add(key)
        try:
            st = p.stat()
        except OSError:
            continue
        sig = [st.st_mtime, st.st_size]
        if files.get(key, {}).get("sig") == sig:
            continue
        meta: dict = {}
        recs = []
        try:
            for ts, text in PARSERS[tool](p, meta):
                recs.append({"ts": ts, "text": text})
        except OSError:
            continue
        files[key] = {"sig": sig, "tool": tool, "session": _session_id(tool, p),
                      "cwd": meta.get("cwd", ""), "title": meta.get("title"), "recs": recs}
        reparsed += 1
    for k in list(files):
        if k not in seen and not Path(k).exists():
            # source transcript deleted: keep what we already captured
            files[k]["sig"] = None

    by_day: Dict[str, List[dict]] = {}
    dedup = set()
    for key, f in files.items():
        for i, r in enumerate(f["recs"]):
            h = hashlib.sha1((f["session"] + r["ts"] + r["text"]).encode()).hexdigest()
            if h in dedup:
                continue
            dedup.add(h)
            text = r["text"]
            rec = {"ts": r["ts"], "tool": f["tool"], "session": f["session"], "title": f.get("title"),
                   "cwd": f["cwd"], "n": i, "source": key.replace(str(HOME), "~", 1),
                   "text": text[:MAX_TEXT]}
            if len(text) > MAX_TEXT:
                rec["truncated_from"] = len(text)
            by_day.setdefault((r["ts"] or "0000-00-00")[:10], []).append(rec)

    ARCHIVE.mkdir(parents=True, exist_ok=True)
    keep_names = set()
    total = 0
    for day, recs in by_day.items():
        recs.sort(key=lambda r: (r["ts"], r["session"], r["n"]))
        # check.py rejects any file over 2 MB, so split a heavy day into parts
        parts: List[List[str]] = [[]]
        size = 0
        for r in recs:
            line = json.dumps(r, ensure_ascii=False) + "\n"
            n = len(line.encode())
            if size + n > PART_BYTES and parts[-1]:
                parts.append([])
                size = 0
            parts[-1].append(line)
            size += n
        for k, lines in enumerate(parts):
            name = f"{day}.jsonl" if k == 0 else f"{day}.part{k + 1}.jsonl"
            keep_names.add(name)
            body = "".join(lines)
            out = ARCHIVE / name
            if not out.exists() or out.read_text() != body:
                out.write_text(body)
        total += len(recs)
    for old in ARCHIVE.glob("*.jsonl"):
        if old.name not in keep_names:
            old.unlink()
    readme = ARCHIVE / "README.md"
    if not readme.exists():
        readme.write_text("Generated by `python3 tools/will_said.py harvest`. Will's own messages, verbatim, "
                          "for retrieval only; never canon. Search with `python3 tools/will_said.py search`.\n")
    CACHE.parent.mkdir(parents=True, exist_ok=True)
    CACHE.write_text(json.dumps({"v": CACHE_VERSION, "files": files}))
    if not quiet:
        print(f"will_said: {total} messages from {len(files)} transcripts ({reparsed} re-read) -> {ARCHIVE}")
    return total, reparsed


# ---------------------------------------------------------------- search

def load(since: Optional[str], tool: Optional[str]) -> List[dict]:
    recs = []
    for f in sorted(ARCHIVE.glob("*.jsonl")):
        if since and f.stem[:10] < since[:10]:
            continue
        for line in f.open():
            r = json.loads(line)
            if tool and r["tool"] != tool:
                continue
            recs.append(r)
    return recs


def compile_pattern(pat: str, word: bool, ignore_case: Optional[bool]) -> re.Pattern:
    body = pat if any(c in pat for c in r"\[](){}|^$*+?") else re.escape(pat)
    if word:
        body = rf"(?<![\w]){body}(?![\w])"
    ic = (not any(c.isupper() for c in pat)) if ignore_case is None else ignore_case
    return re.compile(body, re.I if ic else 0)


def snippet(text: str, m: re.Match, width: int) -> str:
    a, b = max(0, m.start() - width), min(len(text), m.end() + width)
    s = ("…" if a else "") + text[a:b] + ("…" if b < len(text) else "")
    return " ".join(s.split())


def cmd_search(a: argparse.Namespace) -> int:
    if not a.no_harvest:
        harvest(quiet=True)
    rx = compile_pattern(a.pattern, a.word, True if a.ignore_case else None)
    recs = load(a.since, a.tool)
    hits = [(r, rx.search(r["text"])) for r in recs]
    hits = [(r, m) for r, m in hits if m]
    if a.sessions:
        groups: Dict[Tuple[str, str], List[dict]] = {}
        for r, _ in hits:
            groups.setdefault((r["tool"], r["session"]), []).append(r)
        rows = sorted(groups.items(), key=lambda kv: kv[1][0]["ts"])
        for (tool, sess), rs in rows:
            title = rs[0].get("title") or ""
            print(f"{rs[0]['ts'][:16]} → {rs[-1]['ts'][:16]}  {len(rs):3d} hits  {tool:7s} {sess[:12]}  "
                  f"{Path(rs[0]['cwd']).name}  {title[:50]}")
            print(f"    {rs[0]['source']}")
        print(f"\n{len(hits)} messages in {len(groups)} sessions")
        return 0
    by_sess: Dict[Tuple[str, str], List[dict]] = {}
    if a.context:
        for r in recs:
            by_sess.setdefault((r["tool"], r["session"]), []).append(r)
    for r, m in hits[-a.limit:] if a.limit else hits:
        print(f"── {r['ts'][:16]}  {r['tool']} {r['session'][:12]}  {Path(r['cwd']).name}"
              f"{'  · ' + r['title'][:60] if r.get('title') else ''}")
        if a.context:
            seq = by_sess[(r["tool"], r["session"])]
            idx = next(i for i, x in enumerate(seq) if x is r)
            for x in seq[max(0, idx - a.context): idx]:
                print(f"     (before) {' '.join(x['text'].split())[:a.width * 2]}")
        print(f"   » {snippet(r['text'], m, a.width)}")
        if a.context:
            for x in seq[idx + 1: idx + 1 + a.context]:
                print(f"     (after)  {' '.join(x['text'].split())[:a.width * 2]}")
    print(f"\n{len(hits)} messages" + (f" (showing last {a.limit})" if a.limit and len(hits) > a.limit else ""))
    return 0


def main(argv: List[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    h = sub.add_parser("harvest", help="refresh inbox/will-said/ from all transcript stores")
    h.add_argument("--quiet", action="store_true")
    s = sub.add_parser("search", help="search Will's words")
    s.add_argument("pattern", help="text or regex; smart case (any uppercase -> case-sensitive)")
    s.add_argument("--word", action="store_true", help="whole token only (use for single letters like A)")
    s.add_argument("-i", "--ignore-case", action="store_true")
    s.add_argument("--since", help="YYYY-MM-DD")
    s.add_argument("--tool", choices=sorted(PARSERS))
    s.add_argument("--sessions", action="store_true", help="group hits by session")
    s.add_argument("--context", type=int, default=0, help="also show N of Will's messages before/after")
    s.add_argument("--width", type=int, default=240, help="snippet chars each side of the match")
    s.add_argument("--limit", type=int, default=0, help="show only the most recent N hits")
    s.add_argument("--no-harvest", action="store_true", help="skip the incremental refresh")
    a = ap.parse_args(argv)
    if a.cmd == "harvest":
        harvest(quiet=a.quiet)
        return 0
    return cmd_search(a)


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
