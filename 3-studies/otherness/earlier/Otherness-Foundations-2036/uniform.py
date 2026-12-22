"""Distinct equally probable active triples. Integers use paired low bits first."""
from pathlib import Path
import os,json
os.chdir(Path(__file__).resolve().parent)
def B(x,y):
    return sum((x>>i & 1)*(y>>(i^1) & 1) for i in range(8))%2
def check(table,m):
    a=4**m
    assert len(table)==2*(a-1)//3 and len(set(tuple(t) for t in table))==len(table)
    assert sorted(v for t in table for v in t)==[i for i in range(1,a) for _ in range(2)]
    assert all(0<x<y<z<a and x^y==z and B(x,y)==1 for x,y,z in table)
    print('PASS paired dimension',m,'distinct active lines',len(table),'degree 2')
def expand(W,table,m):
    d=4**m
    f={0:0};g={0:W[0][0]}
    for i,(x,y,z) in enumerate(W):
        assert x^y==z and B(x,y)==0
        f.update({x:y,y:z,z:x})
        if i==0:
            for u in (x,y,z):g[u]=f[u]^x
        else:g.update({x:z,y:x,z:y})
    assert all(f[x]!=g[x] for x in range(d))
    for p in (f,g):
        assert set(p.values())=={x^p[x] for x in range(d)}==set(range(d))
        table.extend([[x+d,p[x]+2*d,(x^p[x])+3*d] for x in range(d)])
    check(table,m+1)
def lean(t):return '['+','.join('(%d,%d)'%(x,y) for x,y,z in t)+']'
def build():
    source=json.load(open('spread/weighted.json'))
    assert all(x^y==z for x,y,z,w in source)
    singles=[[x,y,z] for x,y,z,w in source if w==2]
    halves=[[x,y,z] for x,y,z,w in source if w==1]
    table=halves[:];check(table,2)
    expand([[1,4,5],[2,8,10],[3,12,15],[6,11,13],[7,9,14]],table,2)
    expand(json.load(open('spread/W.json'))['0'],table,3)
    Path('spread/uniform.json').write_text(json.dumps(table)+'\n')
    with open('input/Spread/Designs.lean','w') as out:
        print('import Uniform\nnamespace Cover\nset_option maxHeartbeats 8000000\nset_option maxRecDepth 30000',file=out)
        for n,t in [('twice',table),('units',singles),('halves',halves)]:print('def',n,': Table :=',lean(t),file=out)
        print(Path('proof.in').read_text(),file=out)
if __name__=='__main__':build()
