"""Read transcript metadata and scoped visible message text from local Grok stores."""
import base64
import csv
import hashlib
import json
import re
import sqlite3
import sys
from collections import Counter, defaultdict
from datetime import datetime, timezone
from pathlib import Path

HOME = Path.home()
OUT = Path(__file__).resolve().parent
HOST = HOME / ".grok/agent-host-daemon"
BOT = HOME / "Library/Application Support/Grok Bot/sand-client-persistence"
RESCUE = HOME / "Developer/obelisk-target/rescued-grok-2026-12-11"
SCOPE = re.compile(r"obelisk|turn.master|obi.?talk|palomar|qntm.oblsk", re.I)
LANG = re.compile(
    r"(?<![\w-])\.obl\b|\b(?:program|build|make|design|create|new) (?:a |the )?(?:programming )?language\b"
    r"|\b(?:parser|compiler|bytecode|instruction set|abstract machine|language spec(?:ification)?|term calculus|"
    r"domain-specific language|cellular automaton|virtual machine|type system|well.typed|executable semantics)\b",
    re.I,
)
FOUNDATION = re.compile(
    r"\b(?:axiom[s]? [12]|A1/A2|A₁/A₂|bare axiom|original axiom|hand(ed)?ness|forced.or.chosen|"
    r"nappes?|selection law|transport law|admission law|cross.window|semiorthogonal|"
    r"proof carrying|quotient|replay|phase lift|multiplicative sign|comparison graph|signature check)\b",
    re.I,
)
BOT_SCOPE = {
    "024cc146": "Obelisk greeting",
    "59f8e26e": "Research",
    "74ddb40d": "Proof Grinder",
    "bf0b6201": "Pairing mirrors",
    "d7d6307e": "Turn-master handoff",
    "d83e5642": "mathyboy",
}
BOT_TRANSCRIPT = re.compile(r"\.transcript\.replicas\.([a-f0-9-]{36})$")
records = []
events = defaultdict(list)
roles_inventory = Counter()
scope_inventory = Counter()


def text_blocks(content):
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return "\n".join(
            t.get("text", "") for t in content
            if isinstance(t, dict) and t.get("type") == "text" and isinstance(t.get("text"), str)
        )
    return ""


def public_text(content):
    content = re.sub(r"<(?:timestamp|system-reminder|user_info|environment_context|user_rules|agent_transcripts|agent_skills|open_tabs)(?:\s[^>]*)?>.*?</\w+>", "", content, flags=re.S | re.I)
    return content.replace("<user_query>", "").replace("</user_query>", "").strip()


def iso(value):
    if isinstance(value, (float, int)):
        return datetime.fromtimestamp(value/1000, tz=timezone.utc).isoformat(timespec="milliseconds")
    return str(value or "")


def item(anchor, role, content, date="", origin=""):
    return (str(anchor), role, public_text(text_blocks(content)), iso(date), origin)


def short(path):
    return "~/" + str(path.relative_to(HOME))


def digest(text):
    return hashlib.sha256(text.encode()).hexdigest()


def save(surface, ident, path, title, origin, rows, events_here, date="", last="", note=""):
    counts = Counter(x[1] for x in events_here if x[2])
    lang = sum(bool(LANG.search(x[2])) for x in events_here)
    found = sum(bool(FOUNDATION.search(x[2])) for x in events_here)
    nonblank = [x for x in events_here if x[2]]
    date = date or next((x[3] for x in events_here if x[3]), "")
    last = last or next((x[3] for x in reversed(events_here) if x[3]), "")
    pair = surface, ident
    records.append([surface, ident, short(path), title, origin, date, last, rows,
                    counts["author"], counts["user"], counts["assistant"], counts["agent"], lang, found,
                    digest("\n".join(x[1]+" "+x[2] for x in nonblank)), note])
    events[pair] += nonblank


def walk_cli():
    selected = {}
    for path in sorted((HOST / "sessions").glob("*/meta.json")):
        d = json.loads(path.read_text())
        state = "in-scope" if SCOPE.search(str(d.get("workspacePaths", [])) + " " + str(d.get("title",""))) else "metadata-only"
        scope_inventory[(state, d.get("origin",""))] += 1
        if state == "in-scope":
            selected[d["sessionId"]] = d
    for ident, d in selected.items():
        path = HOST / "sessions" / ident / "session.sqlite"
        with sqlite3.connect(path.as_uri()+"?mode=ro&immutable=1", uri=True) as db:
            role_json = "json_extract(cast(value as text),'$.role')"
            select = " FROM cursorDiskKV WHERE key GLOB 'agentKv:blob:*' AND substr(cast(value as text),1,1)='{' AND json_valid(cast(value as text))"
            rows = db.execute("SELECT count(*) FROM cursorDiskKV").fetchone()[0]
            picked = []
            for key, v in db.execute(
                "SELECT key,CAST(value AS TEXT)"+select+f" AND {role_json} IN ('user','assistant') ORDER BY rowid"
            ):
                j = json.loads(v)
                if j["role"] == "user" and isinstance(j["content"], str):
                    continue
                picked.append(item(key, j["role"], j["content"]))
            save("cli-db", ident, path, d.get("title",""), d.get("origin",""), rows, picked,
                 iso(d.get("createdAtMs")), iso(d.get("updatedAtMs")), "Blob keys in rowid order, not a chronology")
    for path in sorted((HOST / "projects").glob("*/agent-transcripts/**/*.jsonl")):
        project = path.relative_to(HOST / "projects").parts[0]
        if not (SCOPE.search(project) or path.stem in selected):
            scope_inventory[("project-transcript-metadata-only", "")] += 1
            continue
        scope_inventory[("project-transcript-opened", "")] += 1
        picked = []
        n = 0
        for n, raw in enumerate(path.open(), 1):
            j = json.loads(raw)
            role = j.get("role")
            if role in ("user", "assistant"):
                picked.append(item(n, role, j.get("message", {}).get("content", j.get("content")), j.get("timestamp", "")))
        note = "Top-level" if path.stem == path.parent.name else "Subagent of " + path.parents[1].name
        save("native-jsonl", path.stem, path, selected.get(path.stem, {}).get("title", ""), project, n, picked, note=note)


def walk_bot(surface, ident, path):
    label = BOT_SCOPE.get(ident[:8])
    if not label:
        save(surface, ident, path, "", "", "", [], note="Roster/session metadata only")
        return
    value = json.loads(path.read_text())["value"]
    raw = value["entries"]
    picked = []
    for i, j in enumerate(raw):
        kind, role = j.get("kind"), j.get("role")
        author = j.get("author") or {}
        if kind == "send-message":
            if j.get("message", {}).get("type") != "text":
                continue
            role = "author" if author.get("kind") == "cursor_user" else "assistant"
            content = j["message"].get("content")
            origin = "Bot about/to agent" if j.get("scope") or j.get("toAgent") else ""
        elif kind == "message":
            origin = ""
            if j.get("fromAgent") or j.get("toAgent"):
                role = "agent"
            elif author.get("kind") == "cursor_user":
                role = "author"
            content = j.get("content")
        else:
            continue
        if role in ("assistant", "author", "agent"):
            picked.append(item(f"entry[{i}] seq={j.get('seq','?')}", role, content, j.get("timestampMs"), origin))
    counts = Counter(r.get("kind","?") for r in raw)
    note = " ".join(f"{k}={v}" for k,v in sorted(counts.items()))
    save(surface, ident, path, label, "", len(raw), picked, note=note)


def read():
    walk_cli()
    for path in sorted(BOT.glob("*.blob")):
        try:
            key = base64.b32decode(path.stem.upper()+"="*(-len(path.stem)%8)).decode()
        except (ValueError, UnicodeError):
            continue
        match = BOT_TRANSCRIPT.search(key)
        if match:
            walk_bot("bot-replica", match[1], path)
    for path in sorted(RESCUE.glob("transcript-*.json")):
        walk_bot("bot-rescue", path.stem.removeprefix("transcript-"), path)


def anchors(terms, ids, pattern=LANG):
    for (surface, ident), block in events.items():
        if ids and not any(ident.startswith(i) for i in ids):
            continue
        for pos, role, content, date, origin in block:
            if terms == "all":
                print(surface, ident[:8], pos, role, date, content[:230].replace("\n", " "))
            else:
                matches = list(pattern.finditer(content))
                if matches:
                    print(surface, ident[:8], pos, role, date, len(matches))
                    for m in matches[:3]:
                        print(" ", content[max(0,m.start()-58):m.end()+64].replace("\n", " "))


def ledger():
    cols = ["surface","session","primary_path","title","origin","first_utc","last_utc","raw_records",
            "explicit_author_text","ui_user_text","assistant_text","agent_text","language_signal_messages",
            "foundations_signal_messages","visible_selection_sha256","notes"]
    root = HOME / ".new-western/archive-recovery/grok-handoff.hiPv1s1o"
    for path in sorted(root.glob("**/transcript-metadata.json")):
        with (path.parent / "session-index.tsv").open() as index:
            size = sum(1 for _ in index) - 1
        save("archived-export", "NW-" + path.parent.name, path, "", "", size, [],
             note="Export index only, New Western scope")
    note = HOME / "Documents/Archives/old-home-20261101/oversight/records/ideate/2026-10-02-grok-invariant-mapping-and-ray-origin"
    save("archived-synthesis", "discord-1555338681458622546", note, "Invariant mapping and ray origin", "Hermes",
         1, [], "2026-10-01", "2026-10-02", "Secondary record with verbatim author questions and corrections")
    with (OUT / "Coverage.tsv").open("w") as f:
        writer = csv.writer(f, delimiter="\t", lineterminator="\n")
        writer.writerow(cols)
        for row in sorted(records):
            surface, ident = row[:2]
            others = [r[0] for r in records if r[1] == ident and r[0] != surface]
            if others:
                base = [entry[2] for entry in events[(surface, ident)]]
                row[-1] += " / " + " ".join(
                    f"shared-text-{s}={len(set(base)&{e[2] for e in events[(s,ident)]})}"
                    for s in sorted(set(others))
                )
            writer.writerow(row)
    print("Scope counts", sorted(scope_inventory.items()))
    print("Coverage counts", sorted(Counter(r[0] for r in records).items()))
    print("Language and foundation screen totals", {s:(sum(r[12] for r in records if r[0]==s),
                                                          sum(r[13] for r in records if r[0]==s))
                                                for s in {r[0] for r in records}})


if __name__ == "__main__":
    read()
    if len(sys.argv) > 1:
        command, *ids = sys.argv[1:]
        anchors(command, ids, FOUNDATION if command == "foundation" else LANG)
    else:
        ledger()
