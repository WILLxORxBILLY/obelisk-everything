#!/usr/bin/env python3
"""Native dual turns, signed case transport, and static symmetry cancellation barrier."""
from pathlib import Path
import json
from itertools import combinations
from collections import Counter
ROOT=Path(__file__).resolve().parent
R=[22,41,73,134,97,146,148,104]; E=[1<<i for i in range(8)]; V=range(256)
S=tuple(sorted(json.loads((ROOT/"receipt.json").read_text())["case_witness"]))
par=lambda x:x.bit_count()%2
def dual(a):
    z=0
    for i in range(8):
        if a>>i&1:z^=R[i]
    return z
def B(a,b):return par(dual(a)&b)
def q(a):return (par(a)+sum(B(E[i],E[j]) for i in range(8) for j in range(i+1,8) if a&E[i] and a&E[j]))%2
charged=[x for x in V if q(x)]
def T(a,x):return x^(a if B(a,x) else 0)
def D(a,x):return x^(dual(a) if par(a&x) else 0)
def ev(S,v):return sum(par(v&x)<<i for i,x in enumerate(S))
def coc(u,v):return sum((v&((1<<i)-1)).bit_count() for i in range(10) if u>>i&1)%2
def invsign(p,u):return sum(p[i]>p[j] for i in range(10) for j in range(i+1,10) if u>>i&1 and u>>j&1)%2
def permutation_move(p,u):return sum(1<<p[i] for i in range(10) if u>>i&1)
rootword=[ev(S,v) for v in V]; signchecks=0; phasechecks=0
for a in charged:
    moved=tuple(D(a,x) for x in S); new=tuple(sorted(moved)); p=[new.index(x) for x in moved]
    p_inv=[p.index(i) for i in range(10)]
    for v in V:
        u=rootword[v]; target=ev(new,T(a,v))
        assert target==permutation_move(p,u)
        assert invsign(p,u)==invsign(p_inv,target)
        for b in E:
            w=rootword[b]; y=ev(new,T(a,b))
            # Covariance of the ordered-word product under the case permutation.
            assert coc(u,w)^invsign(p,u^w)==invsign(p,u)^invsign(p,w)^coc(target,y)
            signchecks+=1
        if new==S:
            # Actual local signed quarter-turn differs from chart permutation by
            # a single case-generator orientation flip, at the lower-index endpoint.
            h=rootword[a]; i=next(i for i in range(10) if h>>i&1)
            actual=coc(h,u) if B(a,v) else 0
            assert actual^invsign(p,u)==(u>>i&1)
            phasechecks+=1
# Independent symmetric incidence of the entire moving atlas.
charts=[tuple(map(int,line.split(",")[:10])) for line in (ROOT/"charts.csv").read_text().splitlines()[1:]]
counts=Counter(x for S1 in charts for x in S1); paircounts=Counter((i,j) for S1 in charts for i,j in combinations(S1,2))
assert len(counts)==135 and set(counts.values())=={896}
assert all(x and q(dual(x))==0 for x in counts)
hist={0:Counter(),1:Counter()}
for a,b in combinations(sorted(counts),2):hist[B(dual(a),dual(b))][paircounts[a,b]]+=1
assert hist[0]=={64:4725} and hist[1]=={56:4320}
# Native .obl transport uses grade representation of case covectors via the derived B.
arr=lambda x:json.dumps(x,separators=(',',':'))
lines=["# Actual dual case transport in the existing native grade chart."]
atoms=[f"a{i}" for i in range(8)]
lines.append("model Moving_atlas { port ["+",".join(atoms)+"] compare = "+arr([[B(x,y) for y in E] for x in E])+" }")
for v in V:
    xs=[atoms[i] for i in range(8) if v&E[i]];expr=xs[0] if xs else "other(a0,a0)"
    for x in xs[1:]:expr=f"other({expr},{x})"
    lines.append(f"p{v} = {expr}")
g=[dual(x) for x in S];assert all(dual(x)==y for x,y in zip(g,S))
lines.append("case start = ["+",".join(f"p{x}" for x in g)+"]")
lines.append("read zero10 = "+arr([0]*10))
for i in range(8): lines.append(f"read orig{i} = compare(a{i},start)")
for a in charged:
    lines.append(f"case c{a} = ["+",".join(f"turn(p{a},p{x})" for x in g)+"]")
    for i in range(8):
        lines.append(f"read r{a}_{i} = compare(turn(p{a},a{i}),c{a})")
        lines.append(f"prove force(zero10,0,other(r{a}_{i},orig{i}),0)")
(ROOT/"MovingAtlas.obl").write_text("\n".join(lines)+"\n")
# All monomial cancellation tests on each complete static orbit.
orbsets={"Charged":[dual(a) for a in V if q(a)],"Singular":[dual(a) for a in V if not q(a)],"Entire":list(V)}
tests={}
for name,rows in orbsets.items():
    lines=[f"model Static_{name} {{ case {len(rows)} }}","read all_indices = "+arr(list(range(len(rows)))),"read m0 = "+arr([1]*len(rows))]
    cols={0: [1]*len(rows)}
    for i in range(8): lines.append(f"read m{1<<i} = "+arr([x>>i&1 for x in rows]));cols[1<<i]=[x>>i&1 for x in rows]
    cnt=Counter(); first=10; att=[]
    for mask in V:
        if mask.bit_count()>1:
            i=mask&(-mask);j=mask^i
            cols[mask]=[a&b for a,b in zip(cols[j],cols[i])]
            lines.append(f"read m{mask} = change(m{j},m{i})")
        bit=sum(cols[mask])%2
        lines.append(("refute" if bit else "prove")+f" cancel([m{mask}],all_indices)")
        cnt[(mask.bit_count(),bit)]+=1
        if bit:
            first=min(first,mask.bit_count());att.append(mask)
    assert first==(8 if name=="Entire" else 6)
    (ROOT/f"Static{name}.obl").write_text("\n".join(lines)+"\n")
    tests[name]={"case_count":len(rows),"minimum_delta_degree":first,"minimum_products":first-1,"first_witness":next(mask for mask in att if mask.bit_count()==first),"judgments":256}
out={"sign_transport_basis_product_checks":signchecks,"local_quarterturn_character_checks":phasechecks,
     "case_union":len(counts),"charts_per_point":896,"pair_B0_count":4725,"charts_per_B0_pair":64,"pair_B1_count":4320,"charts_per_B1_pair":56,
     "native_atlas_judgments":960,"static_tests":tests}
(ROOT/"dynamic-receipt.json").write_text(json.dumps(out,indent=2)+"\n")
print(json.dumps(out,indent=2))

