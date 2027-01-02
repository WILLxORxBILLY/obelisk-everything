"""Row-by-row difference between two copies of theory/CLAIMS.jsonl (tracker #211, workstream P3).

Agent-written, 2026-11-13, by ratchet for the head session b7231f99. Prints each id added, removed or changed, and
for a changed row each field that differs, with both values (long values shortened). Compared content (statement,
status, approval key and quote) is marked COMPARED so it cannot be missed. Reads only.

Usage: python3 records/runs/20261113-register-sync/rowdiff.py BEFORE.jsonl AFTER.jsonl
"""
import json
import sys


def load(path):
    return {r["id"]: r for r in (json.loads(l) for l in open(path, encoding="utf-8") if l.strip())}


def short(value, width=180):
    text = json.dumps(value, ensure_ascii=False, sort_keys=True)
    return text if len(text) <= width else text[: width - 3] + "..."


def main(before_path, after_path):
    before, after = load(before_path), load(after_path)
    added = [i for i in after if i not in before]
    removed = [i for i in before if i not in after]
    changed = [i for i in before if i in after and before[i] != after[i]]
    print(f"rows: {len(before)} -> {len(after)}; added {len(added)}, removed {len(removed)}, changed {len(changed)}")
    for rid in added:
        row = after[rid]
        where = ", ".join(f"{c['path']}:{c['lines'][0]}" for c in row.get("carriers", []))
        print(f"ADDED {rid} ({row['kind']}, {row['status']} under {(row.get('approval') or {}).get('key')}) at {where}: "
              f"{short(row['statement'], 140)}")
    for rid in removed:
        print(f"REMOVED {rid}")
    for rid in changed:
        o, n = before[rid], after[rid]
        fields = sorted(k for k in set(o) | set(n) if o.get(k) != n.get(k))
        print(f"CHANGED {rid}: {', '.join(fields)}")
        for name in fields:
            if name == "approval":
                inner = sorted(k for k in set(o.get(name) or {}) | set(n.get(name) or {})
                               if (o.get(name) or {}).get(k) != (n.get(name) or {}).get(k))
                mark = " COMPARED" if {"key", "quote"} & set(inner) else ""
                print(f"    approval.{','.join(inner)}{mark}: {short({k: (o.get(name) or {}).get(k) for k in inner})}"
                      f" -> {short({k: (n.get(name) or {}).get(k) for k in inner})}")
                continue
            mark = " COMPARED" if name in ("statement", "status") else ""
            print(f"    {name}{mark}: {short(o.get(name))} -> {short(n.get(name))}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(*sys.argv[1:3]))
