# tracker #104, W-074: read-only. For each named ruling, find in the head sessions' transcripts the user message that
# carried it and the next-step box (wrap_up) shown just before it; report whether the message equals a button's message
# or label. Usage: python3 -I find_clicks.py <transcript.jsonl>... ; prints JSON. The account e-mail is never printed.
import json, sys, re
TARGETS = {
 "W-031": "Keep the tent as the working default",
 "W-036": "Leave it", "W-045": "Run the same frozen plan once more", "W-046": "Restore the missing line",
 "W-048": "Yes, fast-forward main with the real-text check", "W-057": "Merge", "W-058": "Hold",
}
def text_of(msg):
    c = msg.get("content")
    if isinstance(c, str): return c
    if isinstance(c, list):
        return "\n".join(b.get("text", "") for b in c if isinstance(b, dict) and b.get("type") == "text")
    return ""
out = []
for path in sys.argv[1:]:
    last_box = None
    for line in open(path, encoding="utf-8"):
        try: r = json.loads(line)
        except Exception: continue
        m = r.get("message") or {}
        if r.get("type") == "assistant" and isinstance(m.get("content"), list):
            for b in m["content"]:
                if b.get("type") == "tool_use" and "wrap_up" in b.get("name", ""):
                    last_box = {"ts": r.get("timestamp"), "ask": b["input"].get("ask"), "actions": b["input"].get("actions")}
        if r.get("type") == "user" and isinstance(m, dict):
            c = m.get("content")
            if isinstance(c, list) and any(isinstance(b, dict) and b.get("type") == "tool_result" for b in c): continue
            t = text_of(m).strip()
            if not t or t.startswith("<"): continue
            for key, head in TARGETS.items():
                if t == head or t.startswith(head):
                    hit = None
                    acts = (last_box or {}).get("actions") or []
                    if isinstance(acts, str):
                        try: acts = json.loads(acts)
                        except Exception: acts = []
                    for a in acts:
                        if t == (a.get("message") or "").strip() or t == (a.get("label") or "").strip(): hit = a
                    out.append({"key": key, "file": path.split("/")[-1], "ts": r.get("timestamp"), "sent": t,
                                "box_ts": (last_box or {}).get("ts"), "box_ask": (last_box or {}).get("ask"),
                                "matching_button": hit, "box_actions": acts})
print(json.dumps(out, indent=1, ensure_ascii=False))
