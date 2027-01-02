"""Run in this directory. Give the path to the historical obelisk-lang build."""
import json,re,subprocess as sp,sys
from pathlib import Path
from collections import Counter
from itertools import combinations
assert __debug__
def git(*a):return sp.check_output(['git',*a],text=True).strip()
def check(p,x):
    if '--write' in sys.argv:Path(p).write_text(x)
    else:assert Path(p).read_text()==x,p
def save(p,x):check(p,json.dumps(x,ensure_ascii=False,indent=1)+'\n')
def refs(p):return {k:h for h,k in map(str.split,Path(p).read_text().splitlines())}
a,b=refs('../../recorder/refs-out.tsv'),refs('refs.tsv')
assert a.keys()<=b.keys()
delta=[];seen=set()
for k,v in sorted(b.items()):
    if a.get(k)==v:continue
    p=a.get(k,git('rev-parse',v+'^'))
    assert git('merge-base',p,v)==p
    log=git('log','--reverse','--format=%H %s',p+'..'+v).splitlines()
    seen.update(t[:40] for t in log)
    paths=git('diff','--no-renames','--name-only',p,v).splitlines()
    delta.append(dict(ref=k,base=p,previous=a.get(k),tip=v,commits=log,paths=len(paths)))
save('delta.json',delta)
print(len(b),'heads',len(delta),'changes',len(b)-len(a),'new',len(seen),'distinct commits',sum(x['paths'] for x in delta),'net paths counted by head')
src=Path('../../recorder/data/Joint.obl').read_text().split('read f =')[0]
G=list(map(int,re.findall('p([0-9]+)',src.split('case grades =')[1])))
assert G==sorted(set(G)) and len(G)==120
S=sorted(set(range(1,256))-set(G))
base=[1<<i for i in range(8)]
def reader(g):return f'col{g}'
def vec(L):return '['+','.join(map(reader,L))+']'
def run(m,neg,tag=""):
    if neg:m=re.sub('(?m)^(prove|refute) ',lambda z:'prove ' if z[1]=='refute' else 'refute ',m)
    path=tag+("Opposite.obl" if neg else "Panel.obl")
    check(path,m)
    def go():
        r=sp.run([sys.argv[1],'run',path],capture_output=True)
        assert r.returncode==2*neg,(r.stderr,r.stdout[-500:])
        return r.stdout
    s=go()
    assert s==go()
    y=json.loads(s)['payload']['result']
    assert all(z['satisfied']!=neg for z in y['judgments'])
    print(path,len(y['judgments']),'native decisions, exit',neg*2)
    return y
src+=''.join(f'read col{k} = compare(p{k},grades)\n' for k in G)
src+=f'prove covers({vec(base)},{vec(G)})\n'
src+=''.join(f'refute covers({vec([y for y in base if x!=y])},col{x})\n' for x in base)
v=run(src,False);run(src,True)
rows={x:v['values'][reader(x)] for x in G}
clash=[tuple(G[n] for n in k['evidence']['collision']) for k in v['judgments'][1:]]
print('drop-axis clashes',clash)
# Recover the pairing directly from native comparisons.
A=[sum(rows[x][G.index(y)]*y for y in base) for x in base]
def lin(x):return sum(((x&z).bit_count()%2)*k for k,z in zip(base,A))
def B(x,y):return (lin(x)&y).bit_count()%2
assert set(map(lin,range(256)))==set(range(256))
assert all(rows[x]==[B(x,y) for y in G] for x in G)
assert all((x^y in G)==((x in G)^(y in G)^B(x,y)) for x in range(256) for y in range(256))
print('reader spectrum',sorted(Counter(sum(B(x,y) for y in S) for x in range(256)).items()))
L=[t for t in G if not B(t,1) and not B(t,2)]
P=[];span={0}
for t in L:
    if t not in span:
        span|={t^z for z in span}
        P.append(t)
assert len(P)==6 and [x for x in range(256) if not any(B(t,x) for t in P)]==[0,1,2,3]
print('six charged detectors',P)
print('first missed axis after deleting each', [next(x for x in S if not any(B(t,x) for t in P if t!=p)) for p in P])
# Quaternions and graph complements from actual hits
planes={tuple(sorted((x,y,x^y))) for x,y in combinations(G,2) if B(x,y)}
sectors={}
for q in sorted(planes):
    for r in S:
        if B(r,q[0]) or B(r,q[1]):continue
        U=tuple(sorted((0,*q,r,*(x^r for x in q))))
        sectors.setdefault(U,[]).append(q)
assert len(planes)==1120 and len(sectors)==7560 and all(len(v)==4 for v in sectors.values())
assert set(Counter(next(x for x in U if x in S) for U in sectors).values())=={56}
# Record conflict is existential in context. Compute all forbidden merges.
bad=set();ok=Counter()
for U,qs in sectors.items():
    for q in qs:
        left={0,*q}
        for x in left:
            for y in set(U)-left:bad.add(tuple(sorted((x,y))))
for x,y in combinations(range(256),2):
    demand=(x==0 or x in G and y in G or ((x in G)!=(y in G) and not B(x,y)))
    assert ((x,y) in bad)==demand
    ok['different' if demand else 'may merge']+=1
assert len({x^y for x,y in bad})==255
alias={r:next(x for x in G if B(x,r)) for r in S}
assert all(alias.get(x,x)!=alias.get(y,y) for x,y in bad)
print('marked contexts',4*len(sectors),sorted(ok.items()))
# Dynamic obstruction for every possible mixed merge, no assumption of linear coding.
sep={}
for r in S:
    for g in G:
        if B(r,g):sep[r,g]=next(t for t in G if B(t,g) and not B(t,r))
assert len(sep)==135*64
print('one-step mixed obstructions',len(sep),'first',next(iter(sep.items())))
# Build the inherited signed conjugation map, test all squares and a negative control.
def eta(x,y):
    return ((x&y).bit_count()+sum(B(e,y&(e-1)) for e in base if e&x))%2
def T(k,x):
    g=x&255
    return x^k^(eta(k,g)<<8) if B(k,g) else x
def sq(k,x):return T(k,T(k,x))
assert all(sq(k,x)==x^(B(k,x&255)<<8) for k in G for x in range(512))
assert len({tuple(sq(k,x)>>8 for k in base) for x in range(256)})==256
print('square tests',len(G)*512,'first false grade-undo',1,2,sq(1,2))
settings=(167,136,13,184,53,138,128,42,113,229)
cuts={k:[] for k in range(6,11)}
for k in cuts:
    for choice in combinations(settings,k):
        null=tuple(x for x in range(1,256) if not any(B(t,x) for t in choice))
        if set(null)<=set(G):cuts[k].append((choice,null))
print('ten-actor roster (size, radical covers, injective frames)',[(k,len(v),sum(not n for _,n in v)) for k,v in cuts.items()])
six=cuts[6][0]
eight=next(c for c,n in cuts[8] if not n and set(six[0])<=set(c))
print('nested panel',six,eight)
Phead=src.split('prove covers')[0]
Phead+=f'prove covers({vec(eight)},{vec(G)})\n'
Phead+=''.join(f'refute covers({vec([u for u in eight if u!=t])},col{t})\n' for t in eight)
p=run(Phead,False,'Nested')
run(Phead,True,'Nested')
print('nested drop-axis clashes',[tuple(G[n] for n in k['evidence']['collision']) for k in p['judgments'][1:]])
# Numerators for the equivariant 121-dimensional encoding, with denominator 8.
import numpy as np
C=[0]+G
U=np.zeros((256,121),dtype=np.int32)
U[C]=8*np.eye(121,dtype=np.int32)
for r in S:
    U[r]=[B(r,z) for z in C]
K=U@U.T
assert all(K[x,x]==64 for x in range(256))
assert all(K[x,y]==0 for x,y in bad)
for c in G:
    p=[T(c,g)&255 for g in range(256)]
    assert np.array_equal(U[np.ix_(p,[C.index(p[g]) for g in C])],U)
for h in [base,eight]:
    assert len({tuple(B(k,g) for k in h) for g in range(256)})==256
print('equivariant real ranks',121,121+256,2*121*16,(121+256)*16,'mixed overlap',K[6,32],'/ 64')
# The peer hyperbolic coordinates supply real monomials. Multiply ascending
# generator masks to obtain exactly the ordered eta convention.
E,F=zip((6,33),(9,18),(105,106),(151,255))
def project(g,L):return sum(B(g,k)<<i for i,k in enumerate(L))
I=np.eye(16,dtype=np.int16)
def mon(g):
    x,z=project(g,F),project(g,E)
    return np.stack([(-1)**((i&z).bit_count()%2)*I[i^x] for i in range(16)],axis=1)
J=[I]
for e in base:J+= [j@mon(e) for j in J]
J=np.stack(J)
for c in range(256):
    assert np.array_equal(J[c].T,(-1)**(c in G)*J[c])
    assert np.array_equal(J[c]@J[c].T,I)
symmetric=J[[0]+S].reshape(136,256)
assert np.array_equal(symmetric@symmetric.T,16*np.eye(136))
# Check actual synchronous intertwining on every signed branch, R numerator.
for c in G:
    R=I+J[c]
    assert np.array_equal(R.T@R,2*I)
    images=np.array([T(c,g) for g in range(256)])
    assert np.array_equal(R@J, (1-2*(images>>8))[:,None,None]*(J[images&255]@R))
for k in base:
    assert all(np.array_equal(J[k]@J[g],(-1)**eta(k,g)*J[k^g]) for g in range(256))
# Actual witness that context-free sharp effects cannot act in the small code.
r,g=6,32
d=next(x for x in S if B(x,r^g))
ov=I+J[r].T@J[g]
assert np.any(ov@J[d]!=J[d]@ov)
print('symmetric basis 136, simultaneous covariance',120*256,'Pauli pencils plus signs, forbidden sharp effect',d)
graph=json.loads(Path('graph.json').read_text())
pins={r['tip'] for r in delta}
assert all(any('/'+v+'/' in n['source'] for n in graph['nodes']) for v in pins)
ids={n['id'] for n in graph['nodes']}
assert len(ids)==len(graph['nodes']) and all(e['from'] in ids and e['to'] in ids for e in graph['edges'])
print(len(ids),'statements',len(graph['edges']),'typed edges, every changed head sampled')
