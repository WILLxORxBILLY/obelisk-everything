"""Inspect identified compactions, subagents, cache aliases and synchronized stores."""
import csv
import json
from collections import Counter
from hashlib import sha256
from pathlib import Path
import re
import sqlite3

from scan import BASE, GLOBAL, HOME, OUT, PROJECTS, DIRECT, SECRET, UUID, connect, path

TURN = re.compile(r"^### Turn (\d+) \(([^)]+)\)\s*$", re.M)
with (OUT/"sessions.tsv").open() as stream:
    sessions = {r["session"]:r for r in csv.DictReader(stream, delimiter="\t")}

segments = []
branches = []
for f in sorted(PROJECTS.glob("*/agent-transcripts/*/compaction/*.md")):
    sid = f.parent.parent.name
    if sid not in sessions:
        continue
    raw = f.read_bytes()
    content = raw.decode(errors="replace")
    if f.name == "INDEX.md":
        segments.append([sid,path(f),"index",len(raw),sha256(raw).hexdigest(),"","","",""])
        continue
    summary, sep, verbs = content.partition("## Verbatim turns")
    markers = list(TURN.finditer(verbs))
    roles = Counter(m.group(2).lower() for m in markers)
    hits = []
    for i,m in enumerate(markers):
        role=m.group(2).lower()
        if role not in ("assistant","human","user"):
            continue
        entry=verbs[m.end():markers[i+1].start() if i+1<len(markers) else len(verbs)]
        if DIRECT.search(entry):
            hits.append(f"{role}:{m.group(1)}")
    segments.append([sid,path(f),"segment",len(raw),sha256(raw).hexdigest(),len(markers),
                     sum(roles[role] for role in ("human","user")),roles["assistant"],"|".join(hits)])
for child,r in sessions.items():
    for obj in json.loads(r["transcripts"]):
        f=Path(obj["source"].replace("~",str(HOME),1))
        if f.parent.name == "subagents":
            branches.append([f.parent.parent.name,child,"transcript-parent",path(f)])
    for kid in json.loads(r.get("subagent_ids") or "[]"):
        branches.append([child,kid,"native-subagent-ref","composerData"])
    if r.get("cloud_alias"):
        branches.append([child,r["cloud_alias"],"search-cloud/local-id-alias","conversation-search.db"])
def write(name, columns, rows):
    with (OUT/name).open("w",newline="") as f:
        w=csv.writer(f,delimiter="\t")
        w.writerow(columns.split())
        w.writerows(rows)
write("compactions.tsv","session source kind bytes sha256 verbatim_markers human assistant language_locators",segments)
write("relationships.tsv","source_id target_id relation locator",branches)

agentrows=[]
for sid in sessions:
    area=BASE/"AgentStores/cursor_agent_stores"/sid
    p=area/".sync/index.sqlite"
    if not p.is_file():
        continue
    # Sync database is an inventory of files, not a transcript.
    wal=p.with_name(p.name+"-wal")
    mode="ro"
    try:
        with connect(p) as db:
            rows=db.execute("select state,count(*) from files group by state").fetchall()
    except sqlite3.Error:
        mode="immutable-WAL-ignored" if wal.is_file() and wal.stat().st_size else "immutable-no-WAL"
        with sqlite3.connect(p.as_uri()+"?mode=ro&immutable=1",uri=True) as db:
            rows=db.execute("select state,count(*) from files group by state").fetchall()
    agentrows.append([sid,path(p),mode,sum(x[1] for x in rows),json.dumps(rows,separators=(",",":"))])
write("agent-stores.tsv","session source mode entries state_counts",agentrows)

cache=[]
with connect(GLOBAL/"conversation-search.db") as db:
    for sid,r in sessions.items():
        if not r.get("cache_only")=="True":
            continue
        # Body length is coverage metadata. Cache authority is never inferred from display text.
        row=db.execute("""
        select c.fts_rowid,length(f.body),length(c.branches),c.updated_at,c.is_archived
        from conversations c join conversation_fts f on f.rowid=c.fts_rowid where c.id=?
        """,(sid,)).fetchone()
        cache.append([sid,r.get("title"),r.get("cloud_alias"),*(row or ("",)*5)])
write("search-cache.tsv","session title strong_local_id_alias row cached_body_chars branch_metadata_chars updated_ms archived",cache)
print(json.dumps({"compaction_indexes":sum(s[2]=="index" for s in segments),
    "compaction_pieces":sum(s[2]=="segment" for s in segments),
    "compaction_verbatim_markers":sum(s[5] for s in segments if s[2]=="segment"),
    "compaction_human_markers":sum(s[6] for s in segments if s[2]=="segment"),
    "compaction_assistant_markers":sum(s[7] for s in segments if s[2]=="segment"),
    "relationships":dict(Counter(r[2] for r in branches)),
    "sync_databases":len(agentrows),"sync_file_entries":sum(r[3] for r in agentrows),
    "cloud_cache_entries":len(cache)},indent=2))
