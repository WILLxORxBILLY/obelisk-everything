import sys, json
p = sys.argv[1]
maxc = int(sys.argv[2]) if len(sys.argv) > 2 else 600
s = open(p, encoding='utf-8', errors='replace').read()
line = s.split("\n")[2].strip()
d = json.loads(line)
ccr = d["ccr"]
print("keys", list(ccr.keys()))
print("has_more", ccr.get("has_more"), "first_id", ccr.get("first_id"), "last_id", ccr.get("last_id"))
data = ccr["data"]
print("n events", len(data))
def trunc(x, n=maxc):
    x = x if isinstance(x, str) else json.dumps(x, ensure_ascii=False)
    return x if len(x) <= n else x[:n] + f"...[+{len(x)-n}]"
for i, ev in enumerate(data):
    kinds = [k for k in ev.keys() if k not in ("created_at", "id", "uuid")]
    ts = ev.get("created_at")
    for k in kinds:
        body = ev[k]
        msg = None
        if isinstance(body, dict):
            msg = body.get("message") or (body.get("internal_anthropic_catchall") or {}).get("message")
        print(f"--- [{i}] {ts} kind={k} keys={list(body.keys()) if isinstance(body, dict) else type(body)}")
        if msg and isinstance(msg, dict):
            content = msg.get("content")
            if isinstance(content, str):
                print("  TEXT:", trunc(content))
            elif isinstance(content, list):
                for c in content:
                    t = c.get("type")
                    if t == "text":
                        print("  TEXT:", trunc(c.get("text", "")))
                    elif t == "tool_use":
                        print("  TOOL_USE:", c.get("name"), trunc(c.get("input"), maxc))
                    elif t == "tool_result":
                        cc = c.get("content")
                        print("  TOOL_RESULT:", trunc(cc, min(maxc, 400)))
                    elif t == "thinking":
                        print("  THINKING:", trunc(c.get("thinking", ""), 300))
                    else:
                        print("  OTHER:", t, trunc(c, 300))
        else:
            print("  BODY:", trunc(body, 500))
