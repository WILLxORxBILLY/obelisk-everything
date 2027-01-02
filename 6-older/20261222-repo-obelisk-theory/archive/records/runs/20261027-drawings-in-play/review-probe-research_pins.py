"""starscream probe, tracker #80: which research-contract pins TC-025 breaks (check_research.mjs cannot load here).
Mimics checkCoverage's section split and whole-file hash; does not render math."""
import hashlib, json, re, subprocess, sys
root = sys.argv[1]
def sections(text):
    out = {}
    for m in re.finditer(r"^## (.+)\n[\s\S]*?(?=^## |\Z)", text, re.M):
        out[m.group(1)] = m.group(0).strip()
    return out
h = lambda s: hashlib.sha256(s.encode()).hexdigest()
old = subprocess.run(["git", "-C", root, "show", "4cb016f:theory/THEORY.md"], capture_output=True, text=True).stdout
new = open(f"{root}/theory/THEORY.md", encoding="utf-8").read()
e = json.load(open(f"{root}/.github/scripts/research_contract.current-edition.json"))
blocks = [b for b in e.values() if isinstance(b, dict) and b.get("bindsTheoryText")]
print("whole file old", h(old)[:12], "new", h(new)[:12], "pinned", [b["theorySha256"]["successor"][:12] for b in blocks if b.get("theorySha256", {}).get("successor")][-1])
so, sn = sections(old), sections(new)
frozen = json.load(open(f"{root}/.github/scripts/research_contract.json"))["theorySections"]
headings = e["tc020CarrierRefresh"].get("headings", {})
for fh in frozen:
    pinned = [b["sections"][fh] for b in blocks if b.get("sections", {}).get(fh)]
    pinned = pinned[-1] if pinned else frozen[fh]
    cur = headings.get(fh, fh)
    print(f"{'CHANGED' if h(sn.get(cur,''))!=pinned else 'ok     '} {fh!r} (current {cur!r}) old-matches-pin={h(so.get(cur,''))==pinned}")
dollar_old, dollar_new = old.count("$"), new.count("$")
print("dollar signs old/new:", dollar_old, dollar_new)
