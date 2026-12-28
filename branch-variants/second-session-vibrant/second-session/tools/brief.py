# compact view of another session's events: human text, assistant text, Agent launches, git pushes
import sys, json, re
p = sys.argv[1]
s = open(p, encoding='utf-8', errors='replace').read()
line = [l for l in s.split("\n") if l.strip().startswith('{"ccr"')][0].strip()
ccr = json.loads(line)["ccr"]
print("has_more", ccr.get("has_more"), "first_id", ccr.get("first_id"), "last_id", ccr.get("last_id"), "n", len(ccr["data"]))
def tr(x, n): 
    x = x if isinstance(x, str) else json.dumps(x, ensure_ascii=False)
    return x if len(x) <= n else x[:n] + f"...[+{len(x)-n}]"
for ev in ccr["data"]:
    ts = ev.get("created_at", "")[11:19]
    for k in ("user", "assistant", "result"):
        if k not in ev: continue
        body = ev[k]; c = body.get("internal_anthropic_catchall") or {}
        sub = c.get("parent_tool_use_id")
        msg = body.get("message") or c.get("message") or {}
        content = msg.get("content")
        if k == "result":
            print(ts, "RESULT", tr(body, 300)); continue
        if isinstance(content, str):
            if not sub: print(ts, k.upper(), "TEXT:", tr(content, 1500))
            continue
        for part in content or []:
            t = part.get("type")
            if t == "text" and not sub:
                print(ts, k.upper(), "TEXT:", tr(part.get("text", ""), 1500))
            elif t == "tool_use" and not sub:
                nm = part.get("name"); inp = part.get("input") or {}
                if nm == "Agent": print(ts, "AGENT:", inp.get("description"), "| model", inp.get("model"), "| effort", inp.get("effort"), "|", tr(inp.get("prompt", ""), 260))
                elif nm == "Bash": print(ts, "BASH:", tr(inp.get("command", ""), 260))
                else: print(ts, "TOOL:", nm, tr(inp, 200))
            elif t == "tool_result" and not sub:
                cc = part.get("content")
                txt = cc if isinstance(cc, str) else " ".join(x.get("text", "") for x in cc if isinstance(x, dict))
                if "task-notification" in txt or "agentId" in txt: continue
                print(ts, "  result:", tr(txt, 500))
