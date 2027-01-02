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
# Derive every atlas basis by cancellation, not by assuming a polarization.
# Mapping all 120 matchings within each chart proves the incidence with all 270 polarizations.
# More efficient: one chart membership per polarization by transverse property.
chart_counts=Counter()
charts=[tuple(map(int,l.split(',')[:10])) for l in (R/'charts.csv').read_text().splitlines()[1:]]
dual=lambda v:sum(p(rec['derived_comparison_rows'][i]&v)<<i for i in range(8))
for chart in charts:
    masks=[sum(p(x&v)<<i for i,x in enumerate(chart)) for v in V]
    duals=[m for m in range(1024) if m.bit_count()==5 and all(not p(m&masks[e]) for e in E)]
    assert len(duals)==2
    # Graph between two minus blocks iff L intersects either summand trivially.
    left={v for v in V if v and not masks[v]&~duals[0]}
    right={v for v in V if v and not masks[v]&~duals[1]}
    for L in polarizations:
        if not (L & (left|right)): chart_counts[L]+=1
assert set(chart_counts.values())=={5376}
all_actions=charged+[-a for a in charged]
full,h120=bfs(seed,all_actions)
assert set(full)==set(states)
def overlap(P,Q):
    A=dict(P); H=dict(Q); I=A.keys()&H.keys()
    agree=all(A[x]==H[x] for x in I)
    exp=4-(len(I).bit_length()-1)
    return (Fraction(1,1<<exp) if agree else Fraction(0), exp, agree)
overlaps=Counter(); relations=Counter()
for Q,d in full.items():
    o,e,agree=overlap(seed,Q)
    assert d==e+2*(not agree)
    overlaps[str(o)]+=1
    relations[(e,agree,d)]+=1
assert all(overlap(seed,move(a,seed))[0]==Fraction(1,2) for a in charged)
forward_hist=Counter(Counter(move(a,seed) for a in charged).values())
assert len({move(a,seed) for a in all_actions})==30
assert set(Counter(move(a,seed) for a in all_actions).values())=={8}
# Each sparse projector is symmetric, idempotent and trace one, using EXACT algebra.
for P in states:
    assert len(P)==16 and all(not q(x) for x,s in P)
    out=Counter()
    for a,b in product(P,repeat=2):
        v,s=prod_word(a,b)
        out[v]+=(-1)**s
    assert {x:n for x,n in out.items() if n}=={x:16*(-1)**s for x,s in P}
moments=[sum((Fraction(k)**t)*n for k,n in overlaps.items())/4320 for t in range(1,5)]
print('root blocks',blocks,'seed',seed,'dist original',h8,'all',h120,'overlap',overlaps,'moments',moments,flush=True)
# Native finite sign algebra: all original eight signed quarter-turns on grades.
arr=lambda x:json.dumps(x,separators=(',',':'))
lines=['# Case-derived rank-eight signed grades and projector relations.',
       'model State_words { case 256 }']
for j in range(10):
    k=j//2; name='Z'*k+('Y' if j%2 else 'X')+'I'*(4-k)
    lines.append(f'word g{j} = word("{name}")')
for v in V:
    ix=[j for j in range(10) if M[v]>>j&1]
    expr='enact('+','.join('g'+str(i) for i in ix)+')' if ix else 'word("IIIII")'
    lines.append(f'word w{v} = {expr}')
for a in E:
    for v in V:
        if B(a,v):
            lines.append(f'word m{a}_{v} = enact(w{a},w{v},enact(w{a^v},"inv"))')
            lines.append(f'read s{a}_{v} = [enact(m{a}_{v},"sign")]')
            lines.append(f'prove force([0],0,s{a}_{v},{C[a][v]})')
# For each root pairing, all five diagonals commute and are involutions; the
# fifth sign is derived from the first four, not a new independent outcome.
for i,P in enumerate(permutations(blocks[1])):
    d=[a^b for a,b in zip(blocks[0],P)]
    for a,b in combinations(d,2):
        nm=f'c{i}_{a}_{b}'
        lines.append(f'word {nm} = enact(w{a},w{b},enact(w{a},"inv"),enact(w{b},"inv"))')
        lines.append(f'read s{nm} = [enact({nm},"sign")]')
        lines.append(f'prove force([0],0,s{nm},0)')
    v,s=0,0
    for a in d:v,s=prod_word((v,s),(a,0))
    assert v==0
    lines.append(f'word f{i} = enact('+','.join('w'+str(x) for x in d)+')')
    lines.append(f'read sf{i} = [enact(f{i},"sign")]')
    lines.append(f'prove force([0],0,sf{i},{s})')
# Native collision/minimum-repair on all 16 sign records of every matching.
lines+=['model Signed_fibre { case 16 }',
        'read label = '+arr(list(range(16)))]
for i in range(4): lines.append(f'read b{i} = '+arr([x>>i&1 for x in range(16)]))
lines.append('prove covers([b0,b1,b2,b3],label)')
for omit in range(4):
    reads=','.join('b'+str(i) for i in range(4) if i!=omit)
    lines.append(f'refute covers([{reads}],label)')
    lines.append(f'refute derive([{reads}],b{omit})')
(R/'StateGeometry.obl').write_text('\n'.join(lines)+'\n')
out=dict(root_blocks=blocks,seed=seed,root_matchings=120,polarizations=270,states=4320,
    charts_per_polarization=5376,original8_dist=dict(sorted(h8.items())),all120_dist=dict(sorted(h120.items())),
    neighbor_degree=30,signed_actors_per_neighbor=8,forward_actor_multiplicity=dict(forward_hist),overlap_counts=dict(overlaps),moments=list(map(str,moments)),
    relation_counts={str(k):v for k,v in relations.items()},projector_product_checks=4320*256,
    native_judgments=sum(x.startswith(('prove ','refute ')) for x in lines))
(R/'state-geometry.json').write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out,indent=2))
