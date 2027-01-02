import json, sys, os
ROOT="/home/user/obelisk-everything"
OUT="/tmp/claude-0/s/756915953289/scratchpad/gap/index2.jsonl"
recs=json.load(open(sys.argv[1]))
for r in recs:
    f=r.pop("file")
    path=os.path.join(ROOT,f)
    q=r["quote"]
    key=q[:40]
    line=None
    with open(path,encoding="utf-8",errors="replace") as fh:
        for i,l in enumerate(fh,1):
            if key in l:
                line=i;break
    if line is None:
        print("NOMATCH",r["folder"],repr(key));continue
    # check full quote within line or line+next
    with open(path,encoding="utf-8",errors="replace") as fh:
        lines=fh.readlines()
    blob=" ".join(x.rstrip("\n") for x in lines[line-1:line+3])
    if q not in blob and q not in "".join(x.rstrip("\n") for x in lines[line-1:line+3]):
        print("PARTIAL",r["folder"],line)
    words=len(q.split())
    if words<15 or words>60: print("WORDS",r["folder"],words)
    r["where"]=f"{f}:{line}"
    o={k:r[k] for k in ["folder","date","kind","claim","quote","where","part","flags"]}
    with open(OUT,"a") as fo: fo.write(json.dumps(o,ensure_ascii=False)+"\n")
    print("OK",r["folder"],line)
