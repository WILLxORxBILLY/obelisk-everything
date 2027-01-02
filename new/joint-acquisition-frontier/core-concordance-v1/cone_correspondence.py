#!/usr/bin/env python3
"""Exact counted cone, F09 decomposition and the case-derived quaternionic folds.
No probabilities supplied apart from explicitly declared uniform counts.
"""
from pathlib import Path
from fractions import Fraction as F
from itertools import combinations,product
from collections import Counter,defaultdict
import json,math
R=Path(__file__).resolve().parent
rec=json.loads((R/'receipt.json').read_text()); S=rec['case_witness']; N=len(S)
V=range(256); E=[1<<i for i in range(8)]
p=lambda x:x.bit_count()%2
M=[sum(p(v&x)<<i for i,x in enumerate(S)) for v in V]
B=lambda a,b:p(M[a]&M[b]); q=lambda a:M[a].bit_count()//2%2
D=rec['dual_case_masks'][1:3]
blocks=[[v for v in V if q(v)==0 and M[v].bit_count()==4 and not M[v]&~m] for m in D]
# First three case-derived singular axes are the F09 mean, residual and visible
# length coordinates; fourth/fifth are reference axes for the two folds.
axis=blocks[0]; aD,aU,aV,aW,aZ=axis
aFoldV=aV^aW; aFoldU=aU^aW
assert all(B(x,y)==(x!=y) for x,y in product(axis,repeat=2))
assert [B(aFoldV,x) for x in axis]==[0,0,1,1,0]
assert [B(aFoldU,x) for x in axis]==[0,1,0,1,0]
def part(reads):
    d=defaultdict(list)
    for i in range(N): d[tuple((M[v]>>i)&1 for v in reads)].append(i)
    return tuple(sorted(tuple(v) for v in d.values()))
def moments(target,P,weights=None):
    w=weights or [1]*N; n=sum(w); counts=[]
    for f in P:
        a=sum(w[i] for i in f if not M[target]>>i&1)
        b=sum(w[i] for i in f if M[target]>>i&1)
        counts.append((a,b))
    mu=F(sum(a-b for a,b in counts),n)
    q2=sum((F((a-b)**2,a+b) for a,b in counts),F(0))/n
    U=1-q2;V=q2-mu**2;t=mu**2+U
    return mu,U,V,t,q2,counts
def sf(z):return str(z)
def part_masks(P):return tuple(sum(1<<i for i in f) for f in P)
def gf_rank(xs):
    b={}
    for a in xs:
        while a:
            j=a.bit_length()-1
            if j in b:a^=b[j]
            else:b[j]=a;break
    return len(b)
# Enumerate all set partitions of ten by restricted-growth recursion, and all
# distinct joint counts at fixed target sign count. No hidden record admitted.
def partitions(n):
    groups=[]
    def go(i):
        if i==n:yield tuple(groups);return
        for j in range(len(groups)):
            groups[j]|=1<<i;yield from go(i+1);groups[j]^=1<<i
        groups.append(1<<i);yield from go(i+1);groups.pop()
    yield from go(0)
eq={2:0,4:0,6:0,8:0}; tested=0
for P in partitions(N):
    tested+=1
    for weight in eq:
        sign=(1<<weight)-1
        # Sum n*q2 exactly; compare only equilibrium cases.
        target=F(N*N+(N-2*weight)**2,2*N)
        val=sum((F((m.bit_count()-2*(m&sign).bit_count())**2,m.bit_count()) for m in P),F())
        if val!=target:continue
        eq[weight]+=1
        free=[m for m in P if (m&sign) not in (0,m)]
        assert len(free)==1 and free[0].bit_count()==5 and abs(5-2*(free[0]&sign).bit_count())==abs(N-2*weight)//2
assert tested==115975
print('all partitions',tested,'equilibrium counts',eq,flush=True)
# Find a real native minimum-rank equilibrium record for each count type.
# Any free five-set can be collapsed by a rank-four linear panel; enumerate
# its annihilator subspaces up to rank four and choose the least covering one.
best={}
for weight in (2,4,6,8):
    target=next(v for v in E+list(V) if M[v].bit_count()==weight)
    witness=None
    for f in combinations(range(N),5):
        if abs(5-2*sum(M[target]>>i&1 for i in f))!=abs(N-2*weight)//2:continue
        allowed=[v for v in V if v and len({M[v]>>i&1 for i in f})==1]
        assert len(allowed)==15
        for k in range(1,5):
            if witness and k>=len(witness[0]):break
            for rs in combinations(allowed,k):
                if gf_rank(rs)!=k:continue
                P=part(rs);mu,U,W,t,q2,counts=moments(target,P)
                if U==W:
                    witness=(rs,P,counts,mu,U,t)
                    break
            if witness and len(witness[0])==k:break
    assert witness
    rs,P,counts,mu,U,t=witness
    best[weight]=dict(target=target,readers=rs,partition=P,counts=counts,d=str(abs(mu)),U=str(U),V=str(U),t=str(t))
print('native rank optimum',best,flush=True)
# Sharp extension: retain every original row and its multiplicity class,
# adjoin a disjoint 3-flat (8 new distinct rows), then add four-copy batches.
# All nonconstant linear reads on the added flat have weight 4, so B,q
# are unchanged. The two actual linear readers must realize the required
# four quadrant counts modulo four; search them, then generate the flat.
target=next(v for v in E+list(V) if M[v].bit_count()==6)
desired=((36,6),(4,24));extension=None
for a in V:
    if not a or a==target:continue
    old=part([a])
    if len(old)!=2:continue
    # Order by actual reader bit, not arbitrary canonical group order.
    old=tuple(tuple(i for i in range(N) if M[a]>>i&1==j) for j in range(2))
    _,_,_,_,_,counts=moments(target,old)
    for flip in [0,1]:
        ds=desired if not flip else desired[::-1]
        if any((x+2-u)%4 or (y+2-v)%4 or x+2>u or y+2>v for (x,y),(u,v) in zip(counts,ds)):continue
        for ds0 in combinations(E,3):
            if gf_rank([sum(p(a&x)<<i for i,x in enumerate(ds0)),sum(p(target&x)<<i for i,x in enumerate(ds0))])!=2:continue
            span0={0}
            for x in ds0:span0|={x^u for u in span0}
            for z in V:
                flat=sorted(z^u for u in span0)
                if 0 in flat or set(flat)&set(S):continue
                source=S+flat
                newweights=[1]*len(source)
                for j,(wantp,wantm) in enumerate(ds):
                    for sign,want in [(0,wantp),(1,wantm)]:
                        loc=[i for i,x in enumerate(source) if p(a&x)==j and p(target&x)==sign]
                        n0=len(loc)
                        assert loc and want>=n0 and (want-n0)%4==0
                        newweights[loc[0]]+=want-n0
                assert sum(newweights)==70
                extended=[x for x,w in zip(source,newweights) for _ in range(w)]
                assert len(set(extended))==18
                assert all(sum(p(v&x) for x in extended)//2%2==q(v) for v in V)
                assert all(sum(p(v&x)*p(u&x) for x in extended)%2==B(v,u) for v,u in product(V,repeat=2))
                assert all(sum(p(v&x) for x in extended)%2==0 for v in V)
                extension=dict(target=target,readers=[a],added_flat=flat,flat_directions=ds0,source=source,weights=newweights,counts=ds,N=70,d='1/7',U='24/49',V='24/49',t='25/49')
                break
            if extension:break
        if extension:break
    if extension:break
assert extension
print('sharp extension',extension,flush=True)
# compare exact weighted signed count moments to intended result
source=extension['source']; w=extension['weights']; a=extension['readers'][0]
c=[(sum(w[i] for i,x in enumerate(source) if p(a&x)==j and not p(target&x)),sum(w[i] for i,x in enumerate(source) if p(a&x)==j and p(target&x))) for j in range(2)]
mu=F(sum(x-y for x,y in c),sum(w));q2=sum(F((x-y)**2,x+y) for x,y in c)/sum(w)
assert (mu,q2)==(F(1,7),F(25,49))
# Generate native .obl word control for axes, their involutions and fold action.
arr=lambda x:json.dumps(x,separators=(',',':'))
lines=['# Case-derived cone/fold correspondence: exact word and finite force judgments.',
       'model CountedFoldWords { case 10 }']
for j in range(10):
    k=j//2;name='Z'*k+('Y' if j%2 else 'X')+'I'*(4-k)
    lines.append(f'word g{j} = word("{name}")')
for v in sorted(set(axis+[aFoldV,aFoldU])):
    lines.append(f'word w{v} = enact('+','.join('g'+str(j) for j in range(10) if M[v]>>j&1)+')')
    lines.append(f'read s{v} = [enact(enact(w{v},w{v}),"sign")]')
    lines.append(f'prove force([0],0,s{v},{q(v)})')
for a,b in list(combinations(axis,2))+list(product([aFoldV,aFoldU],axis)):
    name=f'com{a}_{b}'
    lines.append(f'word {name} = enact(w{a},w{b},enact(w{a},"inv"),enact(w{b},"inv"))')
    lines.append(f'read sig{a}_{b} = [enact({name},"sign")]')
    lines.append(f'prove force([0],0,sig{a}_{b},{B(a,b)})')
# Each native minimum equilibrium record preserves neither target nor future.
for weight,w in best.items():
    lines.append(f'model Eq{weight} {{ case 10 }}')
    lines.append('read target = '+arr([(M[w['target']]>>i)&1 for i in range(N)]))
    for j,v in enumerate(w['readers']):lines.append(f'read r{j} = '+arr([(M[v]>>i)&1 for i in range(N)]))
    names=','.join('r'+str(j) for j in range(len(w['readers'])))
    lines.append(f'refute covers([{names}],target)')
    lines.append(f'prove covers([{names},target],target)')
    lines.append(f'refute derive([{names}],target)')
    lines.append(f'prove derive([{names},target],target)')
# Extended weighted case rows: all reads are computed directly from the 18 profiles.
w=extension['weights']; source=extension['source']; rows=[x for x,k in zip(source,w) for _ in range(k)]
lines.append(f'model Weighted {{ case {len(rows)} }}')
for j,a in enumerate(E):lines.append(f'read r{j} = '+arr([p(a&x) for x in rows]))
lines.append('read target = '+arr([p(target&x) for x in rows]))
lines.append('read allindices = '+arr(list(range(len(rows)))))
lines.append('prove cancel([r0,r1,r2,r3,r4,r5,r6,r7],allindices)')
for a,b in combinations(range(8),2):
    lines.append(f'read p{a}_{b} = change(r{a},r{b})')
    lines.append(('refute' if B(E[a],E[b]) else 'prove')+f' cancel([p{a}_{b}],allindices)')
a=extension['readers'][0];xs=[f'r{i}' for i in range(8) if a>>i&1]
expr=xs[0]
for x in xs[1:]:expr=f'other({expr},{x})'
lines.append(f'read record = {expr}')
lines.append('refute covers(record,target)')
lines.append('prove covers([record,target],target)')
lines.append('refute derive(record,target)')
lines.append('prove derive([record,target],target)')
for j in range(2):lines.append(f'prove force(record,{j},target,"free")')
(R/'ConeCorrespondence.obl').write_text('\n'.join(lines)+'\n')
data=dict(case_source=S,axes=axis,fold_actors=[aFoldV,aFoldU],all_partitions=tested,equilibrium_partitions=eq,native_minimum_records=best,weighted_optimum=extension,native_judgments=sum(l.startswith(('prove ','refute ')) for l in lines))
(R/'cone-correspondence.json').write_text(json.dumps(data,indent=2)+'\n')
print(json.dumps(data,indent=2))
