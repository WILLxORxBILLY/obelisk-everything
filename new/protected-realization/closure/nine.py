"""The complete service from eight ordinary actors and K."""
import oracle as oc
from group import *
import json
import numpy as np
from verify import gate
from compiler import counts
short=[2,32,0,64,16]
def back(w):return [a for a in reversed(w) for _ in range(7 if a else 3)]
def seed9():return ([0,0]+short+[0,0]+back(short))*2
def route():
    l={4:[]}
    q=[4]
    for x in q:
        for a in E:
            y=T(a,x)
            if y in l:continue
            l[y]=[a]+l[x]
            q.append(y)
    return l
def lift():
    for i,e in enumerate(E):
        x=ROWS[i]
        assert q(x) and (i==0 or not joint(x)) and all(B(a,x)==(a==e) for a in E)
    # Ordinary grade transports by conjugation, all have shear zero.
    lifts={e:[e] for e in E}
    for x,(a,b) in PARENTS.items():
        lifts[x]=lifts[a]+lifts[b]+lifts[a][::-1]
    for x,w in lifts.items():
        assert len(w)%2
        for e in E:assert path(w,e)[0]==T(x,e)
    z=[v for a in shear for v in (lifts[a] if a else [0])]
    assert all((tags(z,x)^tags(z,x|256))==(tags(shear,x)^tags(shear,x|256)) for x in A)
    assert table(z)==A
    w=[1,32]*2
    assert table(w)==A and sum(tags(w,x)>>8&1 for x in A)==32
    print('nine-letter reduction; all 120 lifts; shear lift length',len(z),'pure d projection weight 32')
def main():
    lift()
    circuits=json.loads(Path(sys.argv[1]).read_text())
    oc.I=np.eye(16,dtype=np.int64)
    oc.R={}
    for a in E:
        u=oc.I
        for op in circuits[str(a)]['data']:u=gate(op)@u
        oc.R[a]=u
    u=oc.I
    for op in circuits['7']['data']:u=gate(op)@u
    oc.R[7]=u # internal factors of K only
    w=seed9()
    assert oc.signs(w)==[4]
    assert all(tags(w,x)==x for x in CTRL)
    for x in A:
        p=list(oc.direct(w,x))
        for y in range(512):
            z=y
            for a in p:z=P(a,z)
            assert z==y
    paths=route()
    assert len(paths)==120
    lib={x:p+w+back(p) for x,p in paths.items()}
    for x,p in paths.items():
        assert path(p,x)[0]==4
        assert set(lib[x])<=set([0,*E])
    print('grade 4 ordinary',sum((counts(circuits[str(a)]) for a in w if a),Counter()),'K',w.count(0))
    print('nine-symbol lengths',sorted(Counter(map(len,lib.values())).items()),'sum',sum(map(len,lib.values())))
    Path(sys.argv[2]).write_text(json.dumps(lib,sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':main()
