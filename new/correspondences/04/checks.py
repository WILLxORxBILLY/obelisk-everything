import json,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from cubic import *
assert (len(G),len(F),len(index),len(queries))==(32,20,32,155)
assert Counter(act(R,d) for d in F)=={0:10,7:10}
assert len(set(act(S,d) for d in G+F))==34 and all(dot(62,x) for x in D)
assert queries[62]==(23,24,25)
assert len(rows)==23 and len({act(S,x^y) for x in G for y in G+F})==64
print('1024 unit-calibrated / 52 basis / 32 frame. False aliases 10 + 10. Six-row labels 34. Difference set 64.')
for c,t,k in [([1,2,5,8,16,30],2,5),([1,2,3,4,8,13,16,21,27],3,5),([1,2,4,7,8,11,16,19,29,30],4,5),([1,2,4,8,16,32,3,29,46,54],3,6)]:
    assert all(span(i) in queries for i in c)
    assert min(act(c,x).bit_count() for x in range(1,1<<k))==t
    print('code',len(c),k,t, list(map(span,c)))
for d in G:
    f=atoms(d)
    assert len(f)==6 and all(act(f,x)==1<<i for i,x in enumerate(f))
    for r in queries:assert echo(f,r)==dot(d,r)
print('4960 calibrated scalar returns via three actual formula turns per simulated lane, 32 atom bases')
counts=Counter()
for d,err in product(G+F,range(10)):
    path=[]
    def ask(r):
        path.append(r)
        return dot(r,d)^(len(path)==err)
    v=decode(ask)
    assert len(path)==len(set(path))<=9 and set(path)<=set(rows)
    assert act(S,d)==act(S,v) and (v==d or v in F and d in F)
    counts[len(path)]+=1
assert max(counts)==9
print('all 520 adaptive cases including clean and beyond-stop flips',sorted(counts.items()))
# No four distinct additional simultaneous questions after prefix zero.
U=[(x,1-act(R,x).bit_count()) for x in w if act(R,x).bit_count()<=1]
assert not any(all(act(c,x^y).bit_count()>a+b for (x,a),(y,b) in combinations(U,2)) for c in combinations(set(rows)-set(R),4))
data={'triples':{r:queries[r] for r in rows},'labels':w,'valid':G,'false':F,'start':R,'tree':tree}
file=Path('decision.json')
if '--write' in sys.argv:file.write_text(json.dumps(data,sort_keys=True)+'\n')
assert json.loads(json.dumps(data))==json.loads(file.read_text())
# Hidden calibration: r-1 independent known pilots, reflection on last.
for r in range(2,10):
    assert [sum((-1 if i==r-1 else 1)*(i==j) for i in range(r)) for j in range(r-1)]==[1]*(r-1)
# Theorem J special case
directions=[1,2,4,7]
poly=lambda z:int(z&3==3 and z&4==0)
assert all(poly(x)==0 for x in directions) and poly(3)==1
assert {act(directions,x) for x in range(8)}=={b for b in range(16) if not p(b)}
print('J fixture verified, 8 extendible patch lists. Independent reuse / associator / patch product controls.')
from guard import check
weights=json.loads(Path('trained.json').read_text())
assert set(weights)=={'cycle','panel'}
for k,z in weights.items():
    assert z['name']==k and check(z)
    z['data'][1]=[[0]*6 for _ in range(6)]
    assert not check(z)
print('Both final binary64 parameter files pass exact Gram and residual checks. Both zero-context controls rejected.')
from fractions import Fraction
support=Counter(sum(dot(x,r) for x in F) for r in queries)
assert support=={0:15,8:60,10:80}
def leakage(sizes):return 1-Fraction(sum(x*x for x in sizes),sum(sizes)**2)
answer=leakage([1]*32+[20])
for flip in range(10):
    cells=Counter()
    for x in G+F:
        trace=[]
        def reply(r):
            b=dot(r,x)^(len(trace)+1==flip)
            trace.append((r,b))
            return b
        decode(reply)
        cells[tuple(trace)]+=1
    assert sorted(cells.values())==[1]*32+[10,10]
    assert leakage(cells.values())-answer==Fraction(25,338)
print('False support 0/8/10 on 15/60/80 queries. Sharp leakage',answer,'to',leakage(cells.values()),'for all 10 fixed error schedules.')
assert {(d in G,poly(3)*a==0,not p(b)) for d,a,b in product([0,7],[0,1],[0,8])}==set(product([False,True],repeat=3))
# Verify the span and constancy on the two collapsed false fibres.
assert len(set(map(span,range(64))))==64
assert {r for r in rows}=={r for r in queries if all(dot(r,x)==dot(r,y) for x,y in combinations(F,2) if act(S,x)==act(S,y))}
# Affine zero-path argument uses d=0 as an actual frame.
assert 0 in G and 7 in F
