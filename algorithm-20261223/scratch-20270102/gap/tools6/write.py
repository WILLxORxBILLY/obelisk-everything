import json, subprocess, sys, os
sys.path.insert(0, os.path.dirname(__file__))
from recs4 import R
ROOT="/home/user/obelisk-everything"
out="/tmp/claude-0/s/756915953289/scratchpad/gap/index6.jsonl"
folders=[l.rstrip("\n") for l in open("/tmp/claude-0/s/756915953289/scratchpad/gap/slice6.txt") if l.strip()]
have={d["folder"] for d in R}
print("missing:", [f for f in folders if f not in have]); print("extra:", [f for f in have if f not in folders]); print("n", len(R))
bad=0
with open(out,"w") as fo:
  for d in R:
    p=os.path.join(ROOT,d["folder"],d["file"]); q=d["quote"]
    if p.endswith(".pdf"):
        txt=subprocess.run(["pdftotext","-l","1",p,"-"],capture_output=True,text=True).stdout
        ok=q in " ".join(txt.split())
        where=f'{d["folder"]}/{d["file"]} page 1 (PDF; checked via pdftotext)'
    else:
        lines=open(p,encoding="utf-8").read().split("\n")
        ln=[i+1 for i,l in enumerate(lines) if q in l]
        ok=bool(ln); where=f'{d["folder"]}/{d["file"]}:{ln[0] if ln else "?"}'
        if ok:
            g=subprocess.run(["grep","-nF","--",q[:40],p],capture_output=True,text=True).stdout
            ok = str(ln[0])+":" in g
    if not ok: bad+=1; print("FAIL", d["folder"], q[:60])
    wc=len(q.split())
    if wc<15 or wc>60: print("len", wc, d["folder"])
    rec=dict(folder=d["folder"],date=d["date"],kind=d["kind"],claim=d["claim"],quote=q,where=where,part=d["part"],flags=d["flags"])
    fo.write(json.dumps(rec,ensure_ascii=False)+"\n")
print("bad",bad)
