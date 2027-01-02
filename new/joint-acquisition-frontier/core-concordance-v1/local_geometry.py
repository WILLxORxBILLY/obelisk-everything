#!/usr/bin/env python3
"""Case-derived real projectors, signs, native turn metric, and exact overlap."""
import json
from collections import Counter, deque
from itertools import permutations, combinations, product
from pathlib import Path
from fractions import Fraction
R=Path(__file__).resolve().parent
rec=json.loads((R/'receipt.json').read_text())
S=rec['case_witness']; E=[1<<i for i in range(8)]; V=range(256)
p=lambda x:x.bit_count()%2
M=[sum(p(v&x)<<i for i,x in enumerate(S)) for v in V]
B=lambda a,b:p(M[a]&M[b])
q=lambda a:M[a].bit_count()//2%2
charged=[a for a in V if q(a)]
def coc(u,v): return sum((v&((1<<i)-1)).bit_count() for i in range(10) if u>>i&1)%2
C=[[coc(M[a],M[b]) for b in V] for a in V]
def span(xs):
    z={0}
    for x in xs: z|={a^x for a in z}
    return frozenset(z)
def prod_word(u,v): return (u[0]^v[0], u[1]^v[1]^C[u[0]][v[0]])
def charstate(xs,signs=0):
    d={0:0}
    for i,x in enumerate(xs):
        assert not q(x) and all(not B(x,y) for y in d)
        d.update(dict(prod_word((y,s),(x,signs>>i&1)) for y,s in d.items()))
    return tuple(sorted(d.items()))
def T(a,x): return x^(a if B(a,x) else 0)
def move(a,P):
    sign=int(a<0); a=abs(a)
    return tuple(sorted((T(a,x), s^((C[a][x]^sign) if B(a,x) else 0)) for x,s in P))
D=rec['dual_case_masks'][1:3]
blocks=[[v for v in V if q(v)==0 and M[v].bit_count()==4 and not M[v]&~m] for m in D]
assert list(map(len,blocks))==[5,5]
assert all(sum(1 for y in block if B(x,y))==4 for block in blocks for x in block)
assert all(not B(x,y) for x in blocks[0] for y in blocks[1])
matchings=set()
for P in permutations(blocks[1]):
    diag=[a^b for a,b in zip(blocks[0],P)]
    assert span(diag)==span(diag[:4]) and len(span(diag))==16
    assert all(q(x)==0 for x in span(diag))
    matchings.add(span(diag))
assert len(matchings)==120
seed=charstate([a^b for a,b in zip(*blocks)][:4])
# Actual signed conjugation by (1+J_a)/sqrt(2), generated only by original eight native actors.
# Exact BFS on sparse coefficients 16*P; no supplied state list.
def bfs(start,actors):
    d={start:0}; queue=deque([start]); hist=Counter({0:1})
    while queue:
        z=queue.popleft()
        for a in actors:
            y=move(a,z)
            if y not in d:
                d[y]=d[z]+1; hist[d[y]]+=1; queue.append(y)
    return d,hist
states,h8=bfs(seed,E)
assert len(states)==4320
polarizations=Counter(frozenset(x for x,s in P) for P in states)
assert len(polarizations)==270 and set(polarizations.values())=={16}
from math import ceil,log2
# A projector's two quaternionic local density matrices are specified by its
# ten exact singular-word coefficients: 0 if absent, +1/-1 if present.
readers=blocks[0]+blocks[1]
def sig(P,readers):
    v=dict(P);return tuple(0 if x not in v else (-1)**v[x] for x in readers)
bank=sorted(states)
f=Counter(sig(P,readers) for P in bank)
assert Counter(f.values())=={1920:1,24:100}
assert all(tuple(sum(t!=0 for t in k[i:i+5]) for i in (0,5)) in {(0,0),(1,1)} for k in f)
# For each depth, compile all permitted future local read questions by
# pulling back the ten existing readers through every original eight actor.
# Signs are known from the signed turnover and do not alter collision tests.
rset=set(readers); h=[]
while True:
    ordered=sorted(rset); signatures=[sig(P,ordered) for P in bank]
    c=Counter(signatures)
    h.append(dict(depth=len(h),readers=len(rset),distinct_records=len(c),largest_fibre=max(c.values())))
    if len(c)==len(bank): break
    nxt=rset|{T(a,v) for a in E for v in rset}
    assert nxt!=rset
    rset=nxt
# Continue until full coefficient algebra is reachable.
while len(rset)<135:
    nxt=rset|{T(a,v) for a in E for v in rset}
    assert nxt!=rset
    rset=nxt
    h.append(dict(depth=len(h),readers=len(rset),distinct_records=4320,largest_fibre=1))
assert all(not q(a) and a for a in rset)
# The collision algorithm generates the deterministic minimum-width residual
# index in each actual fibre; labels are identifiers, not physical sources.
marg=[sig(P,readers) for P in bank]; seen=Counter(); Ridx=[]
for m in marg:Ridx.append(seen[m]);seen[m]+=1
marg_ids={m:i for i,m in enumerate(sorted(f))}
row_ids=[marg_ids[m] for m in marg]
assert len(set(zip(row_ids,Ridx)))==4320
arr=lambda x:json.dumps(x,separators=(',',':'))
lines=['# Local marginal collisions of exactly the 4320 generated projectors.',
       'model LocalMarginalBank { case 4320 }',
       'read identity = '+arr(list(range(4320))),
       'read marginal = '+arr(row_ids)]
# Ten bits cannot repair the 1920 states at the center. Eleven ranked bits suffice.
for j in range(11):lines.append(f'read repair{j} = '+arr([i>>j&1 for i in Ridx]))
cols=[f'repair{j}' for j in range(11)]
lines.append('refute covers(marginal,identity)')
lines.append('prove covers([marginal,'+','.join(cols)+'],identity)')
for j in range(11):lines.append('refute covers([marginal,'+','.join(c for c in cols if c!=f'repair{j}')+'],identity)')
# Direct encode of future signed observables with offset 1 -> values 0,1,2.
# These are algebraic coefficients, not random measurement results.
for a in sorted(rset):lines.append(f'read ax{a} = '+arr([sig(P,[a])[0]+1 for P in bank]))
cur=set(readers)
for i,d in enumerate(h):
    cols=','.join(f'ax{a}' for a in sorted(cur))
    lines.append(('prove' if d['distinct_records']==4320 else 'refute')+f' covers([{cols}],identity)')
    cur|={T(a,v) for a in E for v in cur}
# Same case rows -> native word anticommutation of local five axes.
lines+=['model LocalSpinFactors { case 256 }']
for j in range(10):
    k=j//2;name='Z'*k+('Y' if j%2 else 'X')+'I'*(4-k)
    lines.append(f'word g{j} = word("{name}")')
for a in readers:
    lines.append(f'word w{a} = enact('+','.join('g'+str(j) for j in range(10) if M[a]>>j&1)+')')
    lines.append(f'read s{a} = [enact(enact(w{a},w{a}),"sign")]')
    lines.append(f'prove force([0],0,s{a},0)')
for a,b in combinations(readers,2):
    lines.append(f'word c{a}_{b} = enact(w{a},w{b},enact(w{a},"inv"),enact(w{b},"inv"))')
    lines.append(f'read s{a}_{b} = [enact(c{a}_{b},"sign")]')
    lines.append(f'prove force([0],0,s{a}_{b},{B(a,b)})')
(R/'LocalGeometry.obl').write_text('\n'.join(lines)+'\n')
rc=dict(marginal_pair_classes=len(f),fibre_histogram=dict(Counter(f.values())),center_both=1920,pure_both=2400,
        min_worst_case_additional_binary_bits=11,pure_pair_conditional_bits=5,local_future_horizons=h,
        native_judgments=sum(x.startswith(('prove ','refute ')) for x in lines))
(R/'local-geometry.json').write_text(json.dumps(rc,indent=2)+'\n')
print(json.dumps(rc,indent=2))
