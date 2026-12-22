"""Read-only Cursor native and transcript inventory. No conversation bodies are exported."""
from collections import Counter, defaultdict
from datetime import datetime, timezone
from hashlib import sha256
from pathlib import Path
import csv
import json
import re
import sqlite3

HOME = Path.home()
BASE = HOME / "Library/Application Support/Cursor"
USER = BASE / "User"
GLOBAL = USER / "globalStorage"
PROJECTS = HOME / ".cursor/projects"
OUT = Path(__file__).resolve().parent
PRIOR = OUT.parents[1] / "verbatim-29199/cursor.md"
UUID = re.compile(r"(?:bc-)?[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}")
SCOPE = re.compile(r"obelisk|qntm[-_]oblsk", re.I)
DIRECT = re.compile(
    r"\.obl\b|32[ -](?:words?|token|verb)|program a language|"
    r"causal nets?|non.?invertible symmetr|indivisible stochastic|"
    r"admission law|recursive otherness|sovereign runtime|force.?logic|"
    r"permanent identity|certifying compiler|force.?dictionary",
    re.I,
)
CORRECTION = re.compile(
    r"\b(?:correction|contradict|refut|counterexample|failed|control|scope|not proved|not actually|withdraw|retract|stale|unproved)",
    re.I,
)
SECRET = re.compile(
    r"(?:sk-(?:proj-)?[a-zA-Z0-9_-]{14,}|gh[pousr]_[a-zA-Z0-9_]{16,}|"
    r"xox[bpars]-[a-zA-Z0-9-]{16,}|Bearer\s+[^\s]+|"
    r"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----|"
    r"(?:api.?key|access.?token|client.?secret|password)\s*[:=]\s*[^\"'\s]{8,})",
    re.I,
)


def connect(p):
    c = sqlite3.connect(p.as_uri() + "?mode=ro", uri=True)
    c.execute("pragma query_only=on")
    c.execute("begin")
    return c


def path(p):
    return str(p).replace(str(HOME), "~", 1)


def clean(text):
    return " ".join(text.split())


def norm(text):
    text = re.sub(r"<(?:open_and_recently_viewed_files|user_info)>.*?</(?:open_and_recently_viewed_files|user_info)>", "", text, flags=re.S)
    text = text.replace("<user_query>", "").replace("</user_query>", "")
    return clean(text)


def iso(value):
    return datetime.fromtimestamp(value / 1000, tz=timezone.utc).isoformat(timespec="seconds") if value else ""


def kv(c, prefix, projection="key,value"):
    return c.execute(f"select {projection} from cursorDiskKV where key>=? and key<? order by key",
                     (prefix, prefix + "~"))


def transcript(pathname, capture=False):
    turns = []
    merkle = sha256()
    records = errors = tool = comp = 0
    with pathname.open("rb") as stream:
        for line in stream:
            merkle.update(line)
            records += 1
            try:
                j = json.loads(line)
            except (ValueError, UnicodeDecodeError):
                errors += 1
                continue
            role = j.get("role")
            if any("compact" in str(j.get(k, "")).lower() or "summary" in str(j.get(k, "")).lower() for k in ("status", "type")):
                comp += 1
            msg = j.get("message", {})
            typ = msg.get("content", [])
            if isinstance(typ, str):
                typ = [{"type": "text", "text": typ}]
            for block in typ:
                if not isinstance(block, dict):
                    continue
                if block.get("type", "").startswith("tool"):
                    tool += 1
                if role in ("user", "assistant") and block.get("type") == "text":
                    raw = block.get("text", "")
                    if isinstance(raw, str) and raw.strip():
                        turns.append((role, records, raw if capture else bool(SCOPE.search(raw))))
    return turns, dict(records=records, malformed=errors, tool_blocks=tool, compaction_markers=comp, sha256=merkle.hexdigest())


def native(c, sid):
    headers = []
    chunks = 0
    checkpoint = 0
    for _, value in kv(c, "composerConvHeaders:" + sid + ":"):
        if isinstance(value, (str, bytes)):
            try:
                j = json.loads(value)
            except ValueError:
                continue
            if isinstance(j, list):
                headers.extend(j)
                chunks += 1
    meta = c.execute("""
        select json_extract(cast(value as text),'$.headerLog.count'),
               json_extract(cast(value as text),'$.fullConversationHeadersOnly'),
               json_extract(cast(value as text),'$.subComposerIds'),
               json_extract(cast(value as text),'$.subagentComposerIds'),
               json_extract(cast(value as text),'$.isContinuationInProgress'),
               json_extract(cast(value as text),'$.isBestOfNParent')
        from cursorDiskKV where key=? and json_valid(cast(value as text))
    """, ("composerData:" + sid,)).fetchone()
    if not headers and meta and meta[1]:
        headers = json.loads(meta[1])
    sub = sorted({str(y) for x in (meta[2:4] if meta else ()) for y in json.loads(x or "[]") if UUID.fullmatch(str(y))})
    summary_projection = """
key, json_extract(cast(value as text),'$.type'),
json_extract(cast(value as text),'$.capabilityType'),
json_extract(cast(value as text),'$.text'),
coalesce(json_array_length(cast(value as text),'$.summarizedComposers'),0),
coalesce(json_array_length(cast(value as text),'$.pastChats'),0),
json_type(cast(value as text),'$.toolFormerData'),
json_extract(cast(value as text),'$.createdAt'),
json_type(cast(value as text),'$.checkpointId')
"""
    prefix = "bubbleId:" + sid + ":"
    objects = {}
    for key, kind, capability, payload, comp, past, tool, created, check in kv(c, prefix, summary_projection):
        role = "user" if kind == 1 else "assistant" if kind == 2 and not tool and "think" not in str(capability).lower() else None
        objects[key[len(prefix):]] = (role, payload if role else None, comp, past, tool, created, check)
    seen = set()
    turns = []
    missing = []
    for index, h in enumerate(headers, 1):
        key = h.get("bubbleId") if isinstance(h, dict) else None
        if key not in objects:
            missing.append(key)
            continue
        seen.add(key)
        role, body, comp, past, tool, at, check = objects[key]
        if role and isinstance(body, str) and body.strip():
            turns.append((role, index, body, key, at, "ordered"))
    for i, key in enumerate(sorted(objects.keys() - seen, key=lambda k: (objects[k][5] or "", k)), 1):
        role, body, *rest = objects[key]
        if role and isinstance(body, str) and body.strip():
            turns.append((role, i, body, key, objects[key][5], "unreferenced"))
    return turns, dict(
        chunks=chunks, headers=len(headers), header_missing=len(missing), native_bubbles=len(objects),
        unreferenced_bubbles=len(objects.keys() - seen), native_missing_header_ids=missing,
        body_without_order=sum(t[-1] == "unreferenced" for t in turns),
        summarized_bubbles=sum(o[2] > 0 for o in objects.values()),
        past_chat_bubbles=sum(o[3] > 0 for o in objects.values()),
        tool_bubbles=sum(o[4] is not None for o in objects.values()),
        checkpoint_bubbles=sum(o[6] is not None for o in objects.values()),
        head_expected=meta[0] if meta else None, subagent_ids=sub,
        ongoing_continuation=bool(meta and meta[4]), best_of_n_parent=bool(meta and meta[5]),
    )


def discover(sql, all_files):
    headers = {}
    workspaces = {}
    ws_results = []
    for folder in sorted((USER / "workspaceStorage").iterdir()):
        dbfile = folder / "state.vscdb"
        if not dbfile.is_file():
            continue
        config = folder / "workspace.json"
        if config.is_file():
            j = json.loads(config.read_text())
            loc = j.get("folder", j.get("workspace", ""))
            if SCOPE.search(loc):
                workspaces[folder.name] = loc
        query = "select key,length(value) from ItemTable where key='composer.composerData' or key like 'composer.%'"
        wal = dbfile.with_name(dbfile.name + "-wal")
        try:
            with connect(dbfile) as c:
                values = c.execute(query).fetchall()
            mode = "read-only native SQLite"
        except sqlite3.OperationalError:
            with sqlite3.connect(dbfile.as_uri() + "?mode=ro&immutable=1", uri=True) as c:
                values = c.execute(query).fetchall()
            mode = "immutable fallback" + (" (WAL not included)" if wal.is_file() and wal.stat().st_size else " (no nonempty WAL)")
        ws_results.append((folder.name, workspaces.get(folder.name, ""), dbfile.stat().st_size, values, mode))
    for sid, wid, start, updated, archive, sub, value in sql.execute(
        "select composerId,workspaceId,createdAt,lastUpdatedAt,isArchived,isSubagent,value from composerHeaders"
    ):
        j = json.loads(value)
        title = j.get("name", "")
        scope_fields = [j.get(key) for key in ("trackedGitRepos", "workspaceIdentifier", "name")]
        relevant = wid in workspaces or bool(SCOPE.search(json.dumps(scope_fields)))
        headers[sid] = {
            "title": title, "workspace": wid, "workspace_path": workspaces.get(wid, ""),
            "start_utc": iso(start), "last_utc": iso(updated), "archived": bool(archive),
            "header_subagent": bool(sub), "header_repo_scope": relevant, "worktree": bool(j.get("isWorktree")),
        }
    fts_file = GLOBAL / "conversation-search.db"
    with connect(fts_file) as fts:
        cur = fts.execute("""
        select c.id,c.source,c.title,length(c.branches),c.fts_rowid,c.is_archived
        from conversations c join conversation_fts f on f.rowid=c.fts_rowid
        where conversation_fts match 'Obelisk OR "qntm oblsk"'
        """)
        fts_hits = {k: (src, title, bl, row, arch) for k,src,title,bl,row,arch in cur}
        count_src = dict(fts.execute("select source,count(*) from conversations group by source"))
    sessions = set(sid for sid, h in headers.items() if h["header_repo_scope"])
    # Independently confirmed cross-scope evidence after the outside-screen run.
    sessions.update((
        "25d65dbe-df61-4489-b4e4-979573c09491",  # Independent investigator handoff
        "3c1fadff-eba0-4924-95db-b123671e59e3",  # Meta-harness question
        "530c755c-7103-4348-a080-f293998561c1",  # Obelisk work/corpus mapping
        "d488bdb5-9cc3-46e4-b300-affe93c76c45",  # Source-to-work attribution and invalidation
        "f08e7e31-684a-41f6-8d3a-32dbc47cb2ef",  # Bounded stochastic-reduction closeout
    ))
    transcripts = defaultdict(list)
    all_transcripts = Counter()
    for f in all_files:
        sid = f.stem if UUID.fullmatch(f.stem) else f.parent.name if UUID.fullmatch(f.parent.name) else ""
        match_project = bool(SCOPE.search(f.relative_to(PROJECTS).parts[0]))
        project = f.relative_to(PROJECTS).parts[0]
        all_transcripts[project] += 1
        if not sid:
            continue
        transcripts[sid].append(f)
        if match_project:
            sessions.add(sid)
    for sid,(kind,title,*rest) in fts_hits.items():
        # Include metadata for all Obelisk-matched cloud-cache entries. Those are search evidence.
        if UUID.fullmatch(sid) and (SCOPE.search(title) or kind == "cloud-cache"):
            sessions.add(sid)
            if sid.startswith("bc-") and sid[3:] in headers:
                sessions.add(sid[3:])
    return headers, sessions, transcripts, fts_hits, count_src, ws_results, all_transcripts


def main():
    sql = connect(GLOBAL / "state.vscdb")
    files = sorted(PROJECTS.glob("*/agent-transcripts/**/*.jsonl"))
    headers, sessions, transcripts, fts, sources, workspaces, transcript_projects = discover(sql, files)
    prior = set(re.findall(r"^## ([0-9a-f-]{36})$", PRIOR.read_text(), re.M)) if PRIOR.is_file() else set()
    rows = []
    focus = []
    done = set()
    agenda = sorted(sessions)
    while agenda:
        sid = agenda.pop(0)
        if sid in done:
            continue
        done.add(sid)
        nt, native_meta = native(sql, sid)
        agenda.extend(x for x in native_meta["subagent_ids"] if x not in done)
        tm, td = [], []
        for f in transcripts[sid]:
            t, m = transcript(f, capture=True)
            tm.append({"source": path(f), **m})
            td += [(r, i, b, path(f)) for r,i,b in t]
        comp = lambda role,text: (role, sha256(norm(text).encode()).hexdigest())
        nn = Counter(comp(r,b) for r,_,b,_,_,_ in nt if norm(b))
        tn = Counter(comp(r,b) for r,_,b,_ in td if norm(b))
        common = nn & tn
        header = headers.get(sid, {})
        ftsrow = fts.get(sid)
        cloud_review = bool(ftsrow and ftsrow[0] == "cloud-cache" and not nt and not td)
        title = str(header.get("title") or (ftsrow[1] if ftsrow else ""))
        direct = defaultdict(list)
        for r,i,b,k,at,typ in nt:
            if DIRECT.search(b) and not SECRET.search(b):
                direct[r].append((typ,i))
                if (r == "user" and len(b) < 6500) or (r=="assistant" and "New programming language" in title):
                    # Export only a short language-specific anchor, excluding unrelated/private bodies.
                    snippet = clean(b)
                    m = DIRECT.search(snippet)
                    focus.append((sid,title,r,f"{typ}:{i}",k,at,snippet[max(0,m.start()-50):m.end()+145]))
        rows.append({
            "session": sid, **header, "title": title, "prior_verbatim": sid in prior,
            **native_meta, "native_turns": len(nt), "native_user": sum(t[0]=="user" for t in nt),
            "native_assistant": sum(t[0]=="assistant" for t in nt),
            "transcripts": tm, "transcript_turns": len(td), "exact_match_turns": sum(common.values()),
            "native_only_turns": sum((nn-tn).values()), "transcript_only_turns": sum((tn-nn).values()),
            "direct_native": {r: ids for r, ids in direct.items()},
            "fts_source": ftsrow[0] if ftsrow else "", "fts_row": ftsrow[3] if ftsrow else "",
            "cache_only": cloud_review, "cloud_alias": sid[3:] if sid.startswith("bc-") and sid[3:] in headers else "",
            "fts_branch_chars": ftsrow[2] if ftsrow else 0,
        })
    columns = ("session title workspace_path workspace start_utc last_utc archived header_subagent worktree prior_verbatim "
               "chunks headers head_expected header_missing native_bubbles unreferenced_bubbles body_without_order "
               "native_turns native_user native_assistant transcript_turns exact_match_turns native_only_turns transcript_only_turns "
               "summarized_bubbles past_chat_bubbles tool_bubbles checkpoint_bubbles subagent_ids best_of_n_parent ongoing_continuation "
               "fts_source fts_row fts_branch_chars cache_only cloud_alias direct_native transcripts").split()
    with (OUT/"sessions.tsv").open("w", newline="") as f:
        w=csv.writer(f,delimiter="\t")
        w.writerow(columns)
        for r in sorted(rows,key=lambda r:(r.get("start_utc",""), r["session"])):
            w.writerow([json.dumps(r[k],ensure_ascii=False,separators=(",",":")) if isinstance(r.get(k),(dict,list)) else r.get(k,"") for k in columns])
    with (OUT/"language-turns.tsv").open("w",newline="") as f:
        w=csv.writer(f,delimiter="\t")
        w.writerow("session title role ordinal native_bubble timestamp short_in_scope_anchor".split())
        w.writerows(focus)
    out = {
        "global_sqlite": path(GLOBAL/"state.vscdb"),
        "global_headers":len(headers),
        "global_composer_data":sql.execute("select count(*) from cursorDiskKV where key >= 'composerData:' and key < 'composerData;'").fetchone()[0],
        "global_fts_sources":sources,
        "global_fts_obelisk_matches":dict(Counter(v[0] for v in fts.values())),
        "transcript_project_file_counts":dict(transcript_projects),
        "workspace_stores":workspaces,
        "scoped_ledger_sessions":len(rows),
        "scoped_jsonl_occurrences":sum(len(r["transcripts"]) for r in rows),
        "scoped_native_present":sum(bool(r["native_bubbles"]) for r in rows),
        "scoped_native_only_sessions":sum(bool(r["native_bubbles"] and not r["transcripts"]) for r in rows),
        "scoped_native_ordered_headers":sum(r["headers"] for r in rows),
        "scoped_native_turns":sum(r["native_turns"] for r in rows),
        "scoped_native_user_turns":sum(r["native_user"] for r in rows),
        "scoped_native_tool_bubbles":sum(r["tool_bubbles"] for r in rows),
        "scoped_native_summarized_bubbles":sum(r["summarized_bubbles"] for r in rows),
        "scoped_native_past_chat_bubbles":sum(r["past_chat_bubbles"] for r in rows),
        "scoped_native_unresolved_order_entries":sum(r["header_missing"] for r in rows),
        "scoped_native_prior_verbatim_sessions":sum(r["prior_verbatim"] for r in rows),
        "direct_scoped_native_sessions":sum(bool(r["direct_native"]) for r in rows),
        "scoped_agent_stores_present":sum((BASE/"AgentStores/cursor_agent_stores"/r["session"]).is_dir() for r in rows),
    }
    (OUT/"surfaces.json").write_text(json.dumps(out, indent=2, ensure_ascii=False)+"\n")
    print(json.dumps({k:v for k,v in out.items() if k != "workspace_stores"},indent=2))


if __name__ == "__main__":
    main()
