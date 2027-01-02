"""Machine geometry and contact schedule. All labels are zero based."""
from pathlib import Path
import json,csv
P=(1,2,64,128,20,73,40,146)
def physical(x):
    v=0
    for j,p in enumerate(P):
        if (x>>j)&1:v^=p
    return v
# decode the wheel parities into port coordinates
decode=[physical(x) for x in range(256)]
encode=[decode.index(x) for x in range(256)]
def wiring():
    for s in range(3):
        a,b,h=8*s,8*((s+1)%3),8*((s+2)%3)
        for i in range(8):
            yield a+i,b+(i^1),h,18*s+i,18*s+i+9
        for i in range(8):
            yield a+i,h,b+i,18*s+8,18*s+17
def emit():
    with open('pins.csv','w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['rod','stop1','stop2','lift','slot1','slot2'])
        for r,line in enumerate(wiring()):w.writerow([r,*line])
    cols=list(wiring())
    groups=[[r for r,c in enumerate(cols) if k in c[3:]] for k in range(54)]
    for rs in groups:
        assert len(rs) in (1,8)
        reads={i for r in rs for i in cols[r][:2]}
        writes={cols[r][2] for r in rs}
        assert not reads&writes and len(writes)==len(rs)
    return dict(basis=P,decode=decode,encode=encode,rods=cols,groups=groups)
if __name__=='__main__':print(json.dumps(emit(),separators=(',',':')))
