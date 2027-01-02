import json, sys
T = "/Users/will/Developer/obelisk/.claude/worktrees/agent-a3fb0c1f3c28aa460/theory/CLAIMS.jsonl"
N = "/private/tmp/claude-501/-Users-will-Developer-obelisk/b7231f99-3b1b-42bc-9c17-de59801065a9/scratchpad/224b/tree/theory/CLAIMS.jsonl"
old = {r["id"]: r for r in map(json.loads, open(T))}
new = {r["id"]: r for r in map(json.loads, open(N))}
print("ids lost", set(old) - set(new), "ids new", set(new) - set(old))
k = lambda r: (r.get("approval") or {}).get("key")
out = []
for i in sorted(old):
    o, n = old[i], new[i]
    if o["status"] != n["status"] or o["statement"] != n["statement"] or k(o) != k(n):
        out.append(f"{i}\t{o['status']} -> {n['status']}\t{k(o)} -> {k(n)}\t"
                   f"{'statement unchanged' if o['statement'] == n['statement'] else 'STATEMENT CHANGED'}")
print("\n".join(out)); print(len(out), "rows changed in status, statement or approval key")
other = [i for i in sorted(old) if old[i] != new[i] and not any(l.startswith(i + "\t") for l in out)]
print("rows with other field changes only:", len(other), other[:60])
