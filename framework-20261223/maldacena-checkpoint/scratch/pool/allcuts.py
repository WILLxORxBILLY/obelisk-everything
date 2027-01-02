import io,contextlib,time,sys
with contextlib.redirect_stdout(io.StringIO()): exec(open("cells12.py").read())
from collections import Counter
part=int(sys.argv[1]); t=time.time(); c=Counter(); vals=Counter(); done=0
for m in range(1,2**11):                      # cell 11 always on side B: every cut once
    if m%4!=part: continue
    a=[i for i in range(n) if m>>i&1]; b=[i for i in range(n) if i not in a]
    T=V.transpose(a+b+[n]).reshape(2**len(a),2**len(b),k)
    T=T[abs(T).sum((1,2))>1e-12][:,abs(T).sum((0,2))>1e-12]
    r=analyse(T,rng,harlow=1); done+=1
    if r is None: c["no two-sided recovery"]+=1; continue
    assert r[1]<1e-6
    ar=tuple(sorted(round(x[3]/A0,3) for x in r[0])); c["two-sided"]+=1; vals[(len(r[0]),ar)]+=1
    if time.time()-t>70: print("stopped early"); break
print("part",part,"cuts",done,dict(c),dict(vals))
