"""Evaluate all initial sets of ready counters, on actual native comparisons.
The first hit must occur in the selected history. No further ordering rule."""
from collections import Counter,defaultdict
import runpy,sys,hashlib,json,subprocess,os
from fractions import Fraction as Q
from itertools import product
from math import comb,prod,isqrt
from pathlib import Path
if not __debug__:raise RuntimeError("Enable assertions")
root=Path(__file__).resolve().parent
work=Path(sys.argv[1]).resolve()
src=root/'Incidence.obl'
api=runpy.run_path(str(root/'incidence.py'))
assert src.read_text()==api['fixture']()
r=json.loads(subprocess.check_output([work/'target/debug/obelisk-lang','run',src],
             env=dict(os.environ,LEAN_PATH=str(work/'tree')),cwd=work))['payload']
assert r['result']['all_satisfied']
assert r['input']['source_sha256']==hashlib.sha256(src.read_bytes()).hexdigest()
print(src.name,r['input']['source_sha256'])
v=r['result']['values']
api['verify']('Incidence',v)
C=api['bank']['classification']
Hs={p:frozenset(h for h in C if p in h) for p in api['packet']}
def kind(p):
    h=Hs[p]
    mark={C[i] for i in h}
    if v['predicted'][api['packet'][p]]:
        assert mark=={(1,0)}
        return 0
    if mark=={(0,0),(0,1)}:
        assert len(h)==286
        return 3
    assert mark in ({(0,0)},{(0,1)})
    return 1+next(iter(mark))[1]

panels=defaultdict(list)
for idx,c in enumerate(api['counters']):
    ports=[p for p,t in api['packet'].items() if v[api['col'](idx)][t]]
    assert len(ports)==sum(c in r for r in api['packets'].values())
    assert all(sum(p in h for p in ports)==1 for h in C)
    counts=Counter(kind(p) for p in ports)
    panels[tuple(counts[j] for j in range(4))].append(ports)
sizes=list(panels)
freq=[len(panels[k]) for k in sizes]
print('Incidences (active, aligned, mixed, either) x counters',list(zip(sizes,freq)))
assert sum(sum(k)*m for k,m in zip(sizes,freq))==930
assert dict(zip(sizes,freq))=={(1,0,0,1):30,(1,1,1,0):2,(1,1,17,0):1,
                               (1,269,1,0):1,(1,269,17,0):2}
# For an aligned-only or mixed-only hit, choosing a uniform compatible
# history splits the whole group equally after summing over copies.
for L in panels.values():
    for ports in L:
        for j in (1,2):
            total=Counter()
            for p in ports:
                if kind(p)==j:
                    for h in Hs[p]:total[h]+=Q(1,len(Hs[p]))
            assert len({total[h] for h in C if C[h]==(0,j-1)})==1
def signature(t):
    return tuple(sum(count*row[i] for count,row in zip(t,sizes)) for i in range(4))
def rates(a,p,m,b):
    n=a+p+m+b
    return min(Q(a,8*n),Q(p+m+b,286*n),Q(p+b,269*n),Q(m+b,17*n))
def residual(u,d):return 64*u-3*(d*d+u)**2
cases=weight=possible=0
best=Q(0)
for t in product(*(range(f+1) for f in freq)):
    if not any(t):continue
    cases+=1
    weight+=prod(comb(f,x) for f,x in zip(freq,t))
    a,p,m,b=signature(t)
    n=a+p+m+b
    s=rates(a,p,m,b)
    if s>best:best=s;witness=[]
    if s==best:witness.append((a,p,m,b))
    # Independently work in fractions and bounds rather than the Lean test.
    u=Q(a,n)
    low,high=Q(max(0,abs(p-m)-b),n),Q(abs(p-m)+b,n)
    if residual(u,high)<=0<=residual(u,low):possible+=1
    if u>Q(3,64):continue
    g=3*u
    if isqrt(g.numerator*g.denominator)**2!=g.numerator*g.denominator:continue
    d2=Q(8,3)*Q(isqrt(g.numerator),isqrt(g.denominator))-u
    print('First square', (a,p,m,b),'U',u,'needed d^2',d2,'actual d range',low,high)
    assert not low**2<=d2<=high**2
assert (cases,weight,possible)==(1115,2**36-1,81)
print('Profiles',cases,'nonempty subsets',weight,'real shell intervals',possible)
assert best==Q(881,259116)<Q(1,294) and witness==[(25,808,52,21)]
print('Maximum',best,'only profile',witness,'gap',Q(1,294)-best)
a,p,m,b=witness[0]
n=a+p+m+b
# Construct the distribution from the individual first hits.
mixed=Q(17*(p+m+b),286)-m
assert 0<=mixed<=b
W=Counter()
for row,amount in {(1,0,0,1):21,(1,1,17,0):1,(1,269,1,0):1,(1,269,17,0):2}.items():
    for ports in panels[row][:amount]:
        for packet in ports:
            for h in Hs[packet]:
                q=Q(1,len(Hs[packet]))
                if kind(packet)==3:
                    q=mixed/(17*b) if C[h][1] else (b-mixed)/(269*b)
                W[h]+=q/n
assert len(W)==287 and sum(W.values())==1
assert {W[h] for h in W if not C[h][0]}=={best}
assert {W[h]/8 for h in W if C[h][0]}=={Q(25,7248)}
print('Common to mixed share',mixed/b,'flat mass',best,'active name',Q(25,7248))
print('All 36',signature(freq),'all packets early mass',Q(12,310))
# Check the first two reduced denominators independently of the primitive formula.
# If 3U and d^2 are rational squares the exact shell can have rational depth.
hits=set()
for n in range(1,962):
    for a in range(1,3*n//64+1):
        u=Q(a,n)
        h=isqrt(3*a*n)
        if h*h!=3*a*n:continue
        d2=Q(8*h-3*a,3*n)
        if isqrt(d2.numerator*d2.denominator)**2==d2.numerator*d2.denominator:
            hits.add(u)
assert hits=={Q(4,147),Q(12,961)}
print('Rational shell U through denominator 961', sorted(hits))
print('PASS')

# An independent preliminary choice of a counter menu. Every hit must stay
# in the history. Exhaust all multisets with fewer than four equiprobable slots.
from itertools import combinations_with_replacement
target=Q(4,147)
keys=[(1,0,0,1),(1,1,1,0),(1,1,17,0),(1,269,1,0),(1,269,17,0)]
def profile(t):
    return tuple(sum(x*row[i] for x,row in zip(t,keys)) for i in range(4))
def normalized(t):
    a,p,m,b=profile(t)
    return tuple(Q(j,a+p+m+b) for j in (a,p,m,b))
menus=defaultdict(list)
for t in product(*(range(len(panels[row])+1) for row in keys)):
    if any(t):menus[normalized(t)[0]].append(t)
for count in (1,2,3):
    candidates=0
    pool=sorted(t for u in menus if u<=count*target
                     for t in menus[u])
    U={t:normalized(t)[0] for t in pool}
    for prefix in combinations_with_replacement(pool,count-1):
        need=count*target-sum(U[t] for t in prefix)
        for last in menus.get(need,()):
            if prefix and last<prefix[-1]:continue
            candidates+=1
            rows=[normalized(t) for t in prefix+(last,)]
            assert sum(r[0] for r in rows)==count*target
            assert sum(r[1] for r in rows)>count*Q(269,294) or sum(r[2] for r in rows)>count*Q(17,294)
    assert candidates==[1,6,7][count-1]
    print(count,'equal slots:',candidates,'multisets with target U, all exceed a flat capacity')
def route(ts,share):
    W=Counter()
    for t in ts:
        n=sum(profile(t))
        assert sum(len(L) for k,x in zip(keys,t) for L in panels[k][:x])==n
        for row,amount in zip(keys,t):
            for ports in panels[row][:amount]:
                for pkt in ports:
                    for h in Hs[pkt]:
                        q=Q(1,len(Hs[pkt]))
                        if kind(pkt)==3:q=share/17 if C[h][1] else (1-share)/269
                        W[h]+=q/(n*len(ts))
    return W
X,Y,Z=(7,0,0,0,2),(15,0,0,1,1),(9,0,1,1,0)
print('Four uniform slots, pre-routing',list(map(profile,(X,Y,Y,Z))))
W=route((X,Y,Y,Z),Q(87,149))
assert sum(W.values())==1 and all(W[h]==Q(8 if C[h][0] else 1,294) for h in C)
assert len([h for h in C if W[h]==Q(1,294)])==286
print('Checked all histories, flat',Q(1,294),'active per raw word',Q(8,294*4096))
control=route((X,Y,Y,Z),Q(1,2))
assert sum(control.values())==1 and set(control)==set(W)
assert sum(control[h] for h in C if C[h][0])==target
D=abs(sum(control[h]*(-1)**C[h][1] for h in C if not C[h][0]))
assert residual(target,D)!=0
print('Same preliminary menus, common split one half: depth',D,'residual',residual(target,D))
# If discards are allowed the sharp retention equals the best minimum times 294.
keep=294*best
assert keep==1-Q(17,43186)
assert Q(25,906)*Q(51,3575)==1-keep
assert Q(25,7248)*(1-Q(51,3575))==best
print('Minimum fixed-menu rejection',1-keep)
print('PASS')
