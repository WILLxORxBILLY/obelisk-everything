"""Compile a one-marker square-charge program via the actual F18 switch compiler."""
import sys, json, runpy, os, subprocess as sp
from pathlib import Path
from tempfile import TemporaryDirectory
from itertools import product
from collections import Counter
import numpy as np
assert __debug__
base=Path(__file__).resolve().parent
binary=Path(sys.argv[1]).resolve()/'obelisk-lang'
out=Path(sys.argv[2]).resolve()
out.mkdir(exist_ok=True,parents=True)
# Restore the native closure and successor table. No precompiled switch supplied.
with TemporaryDirectory() as tmp:
    os.chdir('../../recorder')
    sys.argv=['build.py',str(binary),tmp]
    E=runpy.run_path('build.py')
    for p in Path('data').iterdir():
        assert p.read_bytes()==(Path(tmp)/p.name).read_bytes()
    os.chdir(base)
run,book,query,G,Btable,T,marker,names,F,H,V,apply,direct,tt=(E[k] for k in (
    'run','book','query','G','b','T','Z','names','F','H','V','apply','direct','tt'))
run.__globals__['out']=out
S=[24,205,242,132,96,144,72,88,152,219]
def dot(x,y):return (x&y).bit_count()%2
def c(a):return sum(dot(a,x)<<i for i,x in enumerate(S))
def q(a):return c(a).bit_count()//2%2
def B(a,b):return dot(c(a),c(b))
def span(A):
    s=[0]
    for a in A:s+=[v^a for v in s]
    return s
def xor(xs):
    s=0
    for a in xs:s^=a
    return s
world=range(256)
assert xor(S)==0 and G==[x for x in world if q(x)]
assert all(B(a,x)==Btable(a,x) for a in G for x in G)
D=[d for d in range(1024) if all(not dot(c(a),d) for a in world)]
assert D==[0,481,542,1023]
print('annihilator',D,'native marker',marker,'F H V',F,H,V)
keys=[next(k for k in world if all(dot(s,x)==B(k,x) for x in world)) for s in S]
assert all(not q(k) for k in keys)
print('singular position keys',keys)
# A direct order-four witness over the ten case predicates, all starting markers.
for x,y in product(world,marker):
    z=y
    for s in S:
        if dot(s,x):z=apply(z,H+F)
    assert z==marker[marker.index(y)^q(x)]
print('ten conditional quarter-turns',len(world)*len(marker))
# Search the closure code controls of a desired marker template.
# Each label edits the t flag by u, e by v*t+w. C is an offered binary code.
def derive(label,C,w,bank):
    n=len(label)
    def area(y):
        t=e=0
        for i,h in enumerate(label):
            if y>>i&1:
                e^=((h>>1)&t)^(w>>i&1)
                t^=h&1
        assert t==0 and sum((y>>i&1)*(h>>1) for i,h in enumerate(label))%2==0
        return e
    L=span(C)
    assert len(set(L))==len(bank)==len(L)
    gram=[[area(x)^area(y)^area(x^y) for x in C] for y in C]
    def extend(fields):
        m=len(fields)
        if m==len(C):return fields
        for a in bank:
            if q(a)==area(C[m]) and all(B(a,b)==gram[m][j] for j,b in enumerate(fields)):
                e=extend(fields+[a])
                if e:return e
    fields=extend([])
    assert len(set(span(fields)))==len(bank)
    def key(i):
        return next(k for k in G if k in bank and all(B(a,k)==(C[j]>>i&1) for j,a in enumerate(fields)))
    actors=[key(i) for i in range(n)]
    assert all(area(y)==q(a) and y==sum(B(k,a)<<j for j,k in enumerate(actors))
               for a,y in zip(span(fields),L))
    print('rank',len(C),'basis',fields,'charged keys',actors)
    return [(k,h&1,h>>1,w>>j&1) for j,(k,h) in enumerate(zip(actors,label))]
banks=[[x for x in world if (c(x)&d)==0] for d in D[1:3]]+[list(world)]
programs=[derive([1,3,2,3,3,1,2],[68,10,81,98],8,bank) for bank in banks[:2]]
programs.append(derive([2,1,2,3,1,3,3,3,3,2,3],[5,1032,18,35,67,1152,259,1538],27,banks[-1]))
# Cost comparison and exact leaf verification over the two-odd-resident bank.
allpairs=[(x,y) for x,y in product(G,G)]
assert {x^y for x,y in allpairs}==set(world)
trials=[]
compiled=[]
for j,(P,bank) in enumerate(zip(programs,banks)):
    pairs=[(x,y) for x,y in allpairs if (x^y) in bank and (j==2 or (x in bank and y in bank))]
    assert {x^y for x,y in pairs}==set(bank)
    paths=[]
    for k,u,v,w in P:
        for b,d in [(v,H),(u,F),(w,V)]:
            if b:
                paths.extend(query(2,t,k,d) for t in (0,1))
    word=sum(paths,[])
    # Independently verify each switch component for every incoming target and input.
    for path in paths:
        assert all(i==2 for i,k in path)
    # Per factorization, only the four-state marker changes. Compose the 8 preimage table.
    Z=np.array([marker for _ in pairs],dtype=np.uint8)
    X,Y=(np.asarray(col,dtype=np.uint8)[:,None] for col in zip(*pairs))
    for path in paths:
        for i,k in path:Z=tt[k if k>0 else [X,Y][-k],Z]
    target=np.asarray([[marker[i^q(a^b)] for i in range(4)] for a,b in pairs],dtype=np.uint8)
    assert np.array_equal(Z,target)
    for b in [0,1]:
        x,y=next((x,y) for x,y in pairs if q(x^y)==b)
        trials.append(((x,y,marker[2+b]),word))
    print('switches, turns, starts',len(paths),len(word),Z.size)
    compiled.append(dict(keys=P,paths=paths))
(out/'compiled.json').write_text(json.dumps(compiled,separators=(',',':'))+'\n')
direct('Charge',trials)
# Force and coverage of the ten source terms and the charged observations.
code=book.copy()
for j in range(2):
    code+=['case inp%d = '%j+names('p%d'%next((x,y)[j] for x,y in allpairs if x^y==a) for a in world)]
code+=['read goal = '+names(q(x) for x in world)]
for i,(k,*_) in enumerate(programs[2]):
    code+=['read z%d = other(compare(p%d,inp0),compare(p%d,inp1))'%(i,k,k)]
code+=['refute covers(z0,goal)','prove force(z0,0,goal,"free")','prove force(z0,1,goal,"free")',
       'prove force(z0,2,goal,"infeasible")','prove derive('+names('z%d'%i for i in range(11))+',goal)']
res=run('Domain',code,True)
for i,(k,*_) in enumerate(programs[2]):assert res['z'+str(i)]==[B(x,k) for x in world]
(out/'receipts.json').write_text(json.dumps(run.__globals__['ledger'],sort_keys=True,separators=(',',':'))+'\n')
