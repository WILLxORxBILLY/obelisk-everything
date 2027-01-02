#!/usr/bin/env python3
"""Exact native grade orbit and signed Lie closure for one phase-dressed half-angle.
The half-angle itself is an explicit coherent scalar gate, not a native word.
"""
from pathlib import Path
from collections import deque, Counter
from itertools import product
import json
R=Path(__file__).resolve().parent;rec=json.loads((R/'receipt.json').read_text());S=rec['case_witness']
V=range(256);E=[1<<i for i in range(8)];p=lambda x:x.bit_count()%2
M=[sum(p(a&x)<<i for i,x in enumerate(S)) for a in V]
B=lambda a,b:p(M[a]&M[b]);q=lambda a:M[a].bit_count()//2%2
T=lambda a,x:x^(a if B(a,x) else 0)
def orbit(v,actors):
    d={v:()};que=deque([v])
    while que:
        x=que.popleft()
        for a in actors:
            z=T(a,x)
            if z not in d:d[z]=d[x]+(a,);que.append(z)
    return d
odd={x for x in V if q(x)};even={x for x in V if x and not q(x)}
v=min(even);w=min(x for x in even if B(v,x))
ov=orbit(v,E);ow=orbit(v^w,E)
assert set(ov)==even and set(ow)==odd
assert B(v,w)==1 and q(v^w)==1
# reserve bit e; dressed grade skew iff e+q(a)=1. All nonidentity a,
# e=1 for singular,0 for charged, form traceless complex Lie basis.
labels={(a,1-q(a)) for a in V if a}
assert len(labels)==255
# Any commutator hit gives (a+b,e+f) still basis; no identity hits.
assert all((a^b,e^f) in labels for (a,e),(b,f) in product(labels,repeat=2) if B(a,b))
# From one dressed singular, orbit conjugates give all 135; brackets give all 120.
initial={(a,1) for a in ov}
add={(a^b,0) for a in ov for b in ov if B(a,b)}
assert initial|add==labels and len(add)==120
# Same four locating actors on the local block; all ten charged directions.
loc=[4,1,2,32];loc_span={0}
for a in loc:loc_span|={x^a for x in loc_span}
localodd=odd&loc_span
lo=orbit(4,loc);assert set(lo)==localodd and len(localodd)==10
# Native signed-word fixture of the actual reserved pair, with six Pauli positions.
arr=lambda x:json.dumps(x,separators=(',',':'))
lines=['# A common commuting complex structure on one reserved pair.',
       '# Exact word algebra only; half-angle coherent rotation is an explicitly supplied scalar command.',
       'model ReservedPair { case 10 }']
for j in range(10):
    k=j//2;name='Z'*k+('Y' if j%2 else 'X')+'I'*(5-k)
    lines.append(f'word g{j} = word("{name}")')
for a in sorted(set(E+[v,w,v^w])):
    lines.append(f'word w{a} = enact('+','.join('g'+str(j) for j in range(10) if M[a]>>j&1)+')')
lines+=['word auxX = word("IIIIIX")','word auxZ = word("IIIIIZ")','word J = enact(auxX,auxZ)',
        'read squareJ = [enact(enact(J,J),"sign")]','prove force([0],0,squareJ,1)']
for a in sorted(set(E+[v,w])):
    lines+=[f'word r{a} = enact(J,w{a},enact(J,"inv"),enact(w{a},"inv"))',
            f'read c{a} = [enact(r{a},"sign")]',f'prove force([0],0,c{a},0)']
for a in [v,w]:
    lines+=[f'word dr{a} = enact(J,w{a})',f'read sq{a} = [enact(enact(dr{a},dr{a}),"sign")]',f'prove force([0],0,sq{a},1)']
lines+=[f'word mixed = enact(dr{v},dr{w},enact(dr{v},"inv"),enact(dr{w},"inv"))','read sm = [enact(mixed,"sign")]','prove force([0],0,sm,1)']
# Expose actual orbit path v -> w in original native turn semantics.
lines+=['model PhaseOrbit { port [a0,a1,a2,a3,a4,a5,a6,a7] compare = '+arr([[B(a,b) for b in E] for a in E])+' }']
def expr(a):
    terms=[f'a{i}' for i in range(8) if a>>i&1];res=terms[0]
    for y in terms[1:]:res=f'other({res},{y})'
    return res
lines += [f'p0 = {expr(v)}']
for i,a in enumerate(ov[w]):
    lines.append(f'p{i+1} = turn({expr(a)},p{i})')
lines+=[f'read answer = ['+','.join(f'compare(a{i},p{len(ov[w])})' for i in range(8))+']',
        'prove force('+arr([0]*8)+',0,other(answer,'+arr([B(e,w) for e in E])+'),0)']
(R/'PhaseControl.obl').write_text('\n'.join(lines)+'\n')
res=dict(singular_seed=v,anticommuting_conjugate=w,charged_product=v^w,original_eight_path_to_conjugate=list(ov[w]),
         singular_orbit=len(ov),charged_orbit=len(ow),singular_orbit_max_depth=max(map(len,ov.values())),
         charged_orbit_max_depth=max(map(len,ow.values())),local_four_actor_orbit=len(lo),
         Lie_bracket_pair_checks=255**2,dressed_basis=len(labels),native_judgments=sum(l.startswith(('prove ','refute ')) for l in lines))
(R/'phase-control.json').write_text(json.dumps(res,indent=2)+'\n')
print(json.dumps(res,indent=2))
