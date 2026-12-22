#!/usr/bin/env python3
"""Makes TRANSCRIPT-readable.md from the session's own record (transcript.jsonl inside the export zip, or the live file).
Agent-written, 12 November 2026. Usage: python3 make_readable.py <transcript.jsonl> <out.md>"""
import json, sys, re
src, dst = sys.argv[1], sys.argv[2]
entries = []; will_texts = set()
def blocks(content):
    if isinstance(content, str):
        return [content]
    return [b.get("text", "") for b in content or [] if isinstance(b, dict) and b.get("type") == "text"]
strip = lambda t: re.sub(r"<system-reminder>.*?</system-reminder>", "", t, flags=re.S).strip()
queued = []
for line in open(src):
    try:
        d = json.loads(line)
    except ValueError:
        continue
    ts = (d.get("timestamp") or "")[:19].replace("T", " ")
    typ = d.get("type")
    if typ == "queue-operation" and d.get("operation") == "enqueue" and d.get("content"):
        c = str(d["content"]).strip()
        if not c.startswith("<") and "agent-message" not in c and "task-notification" not in c:
            queued.append((ts, c))
        continue
    if typ not in ("user", "assistant") or d.get("isSidechain"):
        continue
    bl = [b for b in blocks((d.get("message") or {}).get("content")) if b.strip()]
    if not bl:
        continue
    if typ == "assistant":
        entries.append((ts, "Session", "\n\n".join(bl).strip())); continue
    origin = d.get("origin") or {}
    kind = origin.get("kind") if isinstance(origin, dict) else None
    if d.get("isCompactSummary"):
        entries.append((ts, "Automated: summary written when the session's memory was compacted", "\n\n".join(bl).strip()))
    elif kind == "human":
        t = "\n\n".join(x for x in (strip(b) for b in bl) if x and not x.startswith("UserPromptSubmit hook"))
        if t:
            entries.append((ts, "Will (typed, or a button's label)", t)); will_texts.add(t)
    elif kind == "peer":
        entries.append((ts, "Automated: report handed back by a sub-agent (not Will's words)", strip("\n\n".join(bl))))
    elif kind == "task-notification":
        entries.append((ts, "Automated: background task notice", strip("\n\n".join(bl))[:600]))
    elif d.get("promptSource") == "sdk" and not entries:
        entries.append((ts, "The session that started this one (its brief; it quotes Will)", strip("\n\n".join(bl))))
    else:
        t = strip("\n\n".join(bl))
        if t:
            entries.append((ts, "Automated: app message", t[:1500]))
for ts, c in queued:
    if c not in will_texts:
        entries.append((ts, "Will (sent while the session was working)", c)); will_texts.add(c)
entries.sort(key=lambda e: e[0])
with open(dst, "w") as out:
    out.write("# Transcript of the measurement session, readable form\n\n"
              "Generated 12 November 2026 by `make_readable.py` (agent-written) from the session's own record. It keeps what reached the "
              "session and what the session wrote back, in time order. Tool calls and their outputs are left out; they are in the full export "
              "beside this file (`session-export-20261112.zip`, which also holds every sub-agent's transcript). Who each entry is from is taken "
              "from the record's own origin field. A button click arrives as the button's label and cannot be told from typing here; the "
              "session's notes say which answers were clicks. Times are UTC. This file contains a contact address Will typed; it does not "
              "contain the API key.\n\n")
    for ts, who, t in entries:
        out.write(f"---\n\n**{who}** · {ts}\n\n{t}\n\n")
from collections import Counter
print(Counter(w.split(":")[0].split(" (")[0] for _, w, _ in entries))
for ts, who, t in entries:
    if who.startswith("Will") or who.startswith("The session that"):
        print(" ", ts, "|", " ".join(t.split())[:95])
