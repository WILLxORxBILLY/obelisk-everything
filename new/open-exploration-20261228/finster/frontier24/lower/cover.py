"""Prove the exact minimum label deletion for the certified graph."""
from pathlib import Path
import itertools,csv,sys
assert __debug__
def ids(f):return set(map(int,Path(f).read_text().split()))
a=dict(enumerate(itertools.combinations_with_replacement(range(734),2)))
i=ids('initial.txt');g=ids('ledger/open.txt')
assert len(i)==5740 and len(g)==5671 and g<=i
u={a[k][0] for k in g if a[k][0]==a[k][1]}
assert len(u)==220
assert g=={k for k in i if set(a[k])&u}
assert i-g=={k for k in i if not set(a[k])&u}
D={};b=list(csv.DictReader(open('ledger/boxes1024.csv')))
for z in csv.DictReader(open('charge.csv')):
    k,l,r,v=map(int,z.values())
    assert k not in D and (l,r)==a[k] and 0<v<3*(1<<32)
    D[k]=v
assert D.keys()==g
print(len(g),'edges have total coverage by',len(u),'forced loops')
print(len(a)-len(g),'unpenalized pairs')
print('maximum alphabet',734-len(u),'with unordered pairs',514*515//2)
print('penalty times 2^32',min(D.values()),max(D.values()))
p=Path(sys.argv[1])
with open(p/'vertices.csv','w') as out:
    w=csv.writer(out,lineterminator='\n')
    w.writerow('id w0 w1 m0 m1 d0 d1 loop degree maxPenalty_x_2pow32'.split())
    deg=[[] for _ in b]
    for k,z in D.items():
        for j in set(a[k]):deg[j].append(z)
    for k,x in enumerate(b):
        assert int(x['id'])==k
        w.writerow([*x.values(),int(k in u),len(deg[k]),max(deg[k],default=0)])
(p/'cross.ids').write_text(''.join(str(v)+'\n' for v in sorted(i-g)))
