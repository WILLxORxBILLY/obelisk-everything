"""Independent catalogue census, exact erasure fibers, and schedule-free native table driver."""
from pathlib import Path
import sys,os,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from ring import *
@lru_cache(None)
def undo(k,d,q):
    (u,v),=[(a,b) for a,b in product(range(4),repeat=2)if logic(k,a,b)==(d,q)]
    return u,v
def recovery():
    kinds=plan(3,4);assert kinds=='HDDPPP---'
    cases=[{}for k in kinds];triples=[{}for k in kinds]
    for z in range(512):
        data=[z>>j&1 for j in (2,3,4)];pr=[z>>j&1 for j in (5,6,7,8)]
        h=z&3;k,X=initial(h,data,pr)
        for i in range(len(k)):
            t,p,d,q=X[i];prev=X[i-1];j=(i+1)%len(k)
            assert t==X[j][0]=='W'and q==undo(k[j],*X[j][2:])[1]
            for log,key in [(cases[i],(prev,d)),(triples[i],(prev,d,X[j]))]:
                log.setdefault(key,{})[q]=z
            for _ in range(6):
                t1,_=step(k,X);assert t1==i
    assert all(max(map(len,p.values()))==4 for p in cases)
    assert all(max(map(len,p.values()))==1 for p in triples)
    reps=[next(list(v.values())for v in c.values()if len(v)==4)for c in cases]
    print('512 canonical states at seam, 4608 wakes. Max forgotten alternatives 4 -> 1 for every site.')
    print('four-way witnesses by site, input decimal',reps)
    # Unframed replacement and interrupted state are different interventions.
    assert len({tuple(v)for v in reps})>0
    return reps
def census():
    d=json.loads(Path('embedding.json').read_text())
    G=list(map(lambda s:int(s,16),d['gram']))
    count=0
    for col in range(3):
        base=col*112;src=((col-1)%3)*112
        for kind in 'HDP-':
            candidates=[[]for _ in range(112)]
            for j,(a,b,w)in enumerate(rules(kind)):
                u=base+ix[a];v=base+ix[b]
                # No restriction to the intended graph endpoints in this scan.
                for i in range(112):
                    if ((G[u]^G[v])>>(base+i))&1:candidates[i].append((j,u,v,w))
            for r,prev in enumerate(TAGS):
                for i,x in enumerate(TAGS):
                    out=[]
                    for j,u,v,guard in candidates[i]:
                        z=v if guard is None else src+r
                        if (G[z]>>(base+i)&1)==(1 if guard is None else guard):
                            result=(1<<u)^(1<<v)^(1<<(base+i))
                            assert result.bit_count()==1
                            out.append((j,TAGS[result.bit_length()-1-base]))
                    assert tuple(out)==live(kind,prev,x)
                    count+=1
    print('Gram-checked',count,'local pair/type/color configurations')
if __name__=='__main__':census();recovery()
