"""Read local Codex rollouts and publish only project locators and counts."""
import argparse
import collections
import csv
import hashlib
import json
import re
import sqlite3
import subprocess
from pathlib import Path

here = Path(__file__).resolve().parent
codex = Path.home() / ".codex"
baseline = "2026-12-13T05:07:25.314Z"
parser = argparse.ArgumentParser()
parser.add_argument("cutoff", help="Inclusive UTC cutoff in ISO format with milliseconds")
args = parser.parse_args()
keyword = re.compile(r"\bobelisk(?:al|v[1-6])?\b", re.I)
pathy = re.compile(r"/Users/will/(?:Developer/obelisk[^/\s()<>]*/|\.codex/(?:worktrees|visualizations)/)[^\s()<>\"']+")
relative_link = re.compile(r"\]\(\./([^)\s#]+)")


def save(name, header, rows):
    with (here / name).open("w", newline="") as stream:
        out = csv.writer(stream, delimiter="\t", lineterminator="\n")
        out.writerow(header.split())
        out.writerows(rows)


with sqlite3.connect((codex / "state_5.sqlite").as_uri() + "?mode=ro", uri=True) as db:
    registry = {r[0]: r[1:] for r in db.execute(
        "select id, cwd, archived, attached_thread_parent_id from threads")}

files = sorted(p for area in ("sessions", "archived_sessions")
               for p in (codex / area).rglob("*")
               if p.name.endswith((".jsonl", ".jsonl.zst")))
segments, latest, issues = [], [], []
headers = set()
for path in files:
    child = None
    try:
        if path.suffix == ".zst":
            child = subprocess.Popen(["zstd", "-qdc", str(path)], stdout=subprocess.PIPE)
            stream = child.stdout
        else:
            stream = path.open("rb")
        with stream:
            first = json.loads(next(stream))
            if first.get("type") != "session_meta":
                issues.append((str(path.relative_to(codex)), 1, "non-rollout historical export"))
                continue
            meta = first["payload"]
            uid = meta["id"]
            headers.add(uid)
            cwd, archived, parent = registry.get(uid, (meta.get("cwd", ""), "", ""))
            origin = meta.get("source")
            if not parent and isinstance(origin, dict):
                agent = origin.get("subagent")
                if isinstance(agent, dict):
                    parent = agent.get("thread_spawn", {}).get("parent_thread_id")
            workspace = bool(keyword.search(cwd or "") or keyword.search(meta.get("cwd") or ""))
            mentioned = False
            counts = collections.Counter()
            recents = []
            last, first_time = "", first.get("timestamp", "")
            for line, raw in enumerate(stream, 2):
                if raw.startswith(b'{"timestamp":"'):
                    stamp = raw[14:38].decode("ascii")
                    if stamp > args.cutoff:
                        continue
                else:
                    try:
                        stamp = json.loads(raw)["timestamp"]
                    except (ValueError, KeyError):
                        issues.append((str(path.relative_to(codex)), line, "unreadable event"))
                        continue
                    if stamp > args.cutoff:
                        continue
                counts["events"] += 1
                last = max(last, stamp)
                if b'"type":"response_item"' not in raw[:155] or b'"type":"message"' not in raw[:220]:
                    continue
                try:
                    body = json.loads(raw).get("payload", {})
                except ValueError:
                    issues.append((str(path.relative_to(codex)), line, "unreadable message"))
                    continue
                if body.get("role") not in ("user", "assistant"):
                    continue
                message = "\n".join(c.get("text", "") for c in body.get("content", [])
                                    if c.get("type") in ("input_text", "output_text")).strip()
                if not message or message.startswith(("<environment_context>", "<permissions instructions>",
                        "Side conversation boundary.", "<turn_aborted>")):
                    continue
                hit = bool(keyword.search(message))
                mentioned |= hit
                who = "user" if body["role"] == "user" else body.get("phase") or "assistant"
                counts[who] += 1
                if stamp > baseline and who in ("user", "final_answer") and (workspace or hit):
                    candidates = [Path(m.rstrip(".,;:").split("#", 1)[0]) for m in pathy.findall(message)]
                    if workspace and cwd:
                        candidates.extend(Path(cwd) / relative for relative in relative_link.findall(message))
                    refs = sorted({str(p.resolve()) for p in candidates if p.exists()})
                    recents.append((stamp, uid, parent or "", path.name, line, who,
                                    hashlib.sha256(message.encode()).hexdigest(), " | ".join(refs)))
        if first_time > args.cutoff:
            continue
        band = "project-workspace" if workspace else "project-mention" if mentioned else "other"
        segments.append((uid, band, parent or "", archived, str(path.relative_to(codex)),
                         first_time, last, counts["events"], counts["user"], counts["final_answer"]))
        latest.extend(recents)
    finally:
        if child is not None and child.wait() != 0:
            issues.append((str(path.relative_to(codex)), 0, "decompression error"))

save("sessions.tsv", "thread band parent archived path first_utc last_utc events user finals",
     [row for row in segments if row[1] != "other"])
save("recent-messages.tsv", "utc thread parent segment line role sha256 existing_project_files",
     sorted(latest))
missing = [(uid, cwd, archived) for uid, (cwd, archived, _) in registry.items()
           if uid not in headers and keyword.search(cwd or "")]
save("session-gaps.tsv", "thread cwd archived", missing)
save("segment-exceptions.tsv", "path line reason", issues)
print("Previous audit cutoff", baseline)
print("Current audit cutoff", args.cutoff)
print("Rollout paths", len(files), "valid segments through cutoff", len(segments))
print("Archive paths", sum("archived_sessions" in p.parts for p in files),
      "compressed paths", sum(p.suffix == ".zst" for p in files))
print("Thread registry rows", len(registry), "headers with IDs", len(headers),
      "missing project registry rows", len(missing))
for band in ("project-workspace", "project-mention", "other"):
    rows = [row for row in segments if row[1] == band]
    print(band, "segments", len(rows), "threads", len({r[0] for r in rows}),
          "events", sum(r[7] for r in rows), "user and final", sum(r[8]+r[9] for r in rows))
print("Recent user and final records", len(latest), "threads", len({r[1] for r in latest}),
      "finals", sum(r[5] == "final_answer" for r in latest),
      "distinct final hashes", len({r[6] for r in latest if r[5] == "final_answer"}))
print("Segment exceptions", len(issues))
