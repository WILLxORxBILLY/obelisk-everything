"""Build the simulated signed instrument; load no packed controller internals."""
from check import *
from itertools import permutations
P=Path('../discovery-exact/evidence')
kernel=json.loads((D/'kernel.json').read_text())
data,trees,labels=parse('plan')
ps=[p for p in permutations(range(8)) if all(B(E[p[i]],E[p[j]])==B(a,b) for i,a in enumerate(E) for j,b in enumerate(E))]
assert len(ps)==48 and len(trees)==90
with (D/'fixture.bin').open('wb') as out:
    for table in motion:
        for x,z in table:out.write(bytes([x,z]))
    for f in trees:
        for p in ps:
            for x in data[f][2]:
                y=z=0
                for k in range(8):
                    if x>>k&1:
                        z^=coc(y,E[p[k]])
                        y^=E[p[k]]
                # Normalize by the original ordered word's own sign.
                u=0
                for k in range(8):
                    if x>>k&1:
                        z^=coc(u,E[k]);u^=E[k]
                out.write(bytes([y,z]))
(D/'bank.bin').write_bytes(b''.join(A.get(i,bytes(4320)) for i in V))
with (D/'expected').open('w') as out:
    for f,a in kernel.items():
        for t,g,n in a:print(list(trees).index(int(f)),t,list(trees).index(g),n*16,file=out)
