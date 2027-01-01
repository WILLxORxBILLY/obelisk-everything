"""All local integer tests, paired spellings and shared-correction controls."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from four import *
U=[0,0,0,5,13,12,14,10]
def test_sum(v):return sum((-1)**(v>>i&1) for i in U)
q=F[0]
old=[mix(B.cols,t)for t in range(1<<13)]
assert len(set(old))==8192 and all(v&1==0 for v in old)
free=Counter(test_sum(v)for v in old)
shift=Counter(test_sum(v^q)for v in old)
assert not any(s%4 for s in free)
assert all(s%4==2 for s in shift) and test_sum(q)==6
print('test at',U,'V',sorted(free.items()),'q+V',sorted(shift.items()),'base',test_sum(q))
acts=json.loads(Path('orbit.json').read_text())['actions']
assert all(test_sum(q^pack(effective(N[i])for i in range(16)))%4==0 for N in acts[:4])
spoiler=test_sum(q^pack(effective(acts[4][i])for i in range(16)))
assert spoiler%4==2
print('fifth difference',spoiler,'fails divisibility')
# Independent row parity check over disjoint sets of wire indices.
n=0
for p in range(1,6):
    for ks in product(range(1,6),repeat=p):
        starts=list(range(0,5*p,5))
        shared={i for i,k in zip(starts,ks) if k>1}
        for b in range(1,1<<p):
            on=set(indices(b)); extra=set()
            diag=set();target=set()
            for j,(i,k) in enumerate(zip(starts,ks)):
                if j in on:
                    target.update(range(i,i+k))
                    diag.add(i+int(k>=2))
                    extra.update(range(i+2,i+k))
                elif k>=2:diag.add(i)
            assert diag and shared^diag^extra==target
            assert len({t//5 for t in diag})==len(diag)
            n+=1
print(n,'row and multiplicity tests')
# A direct quotient measure for small and large parallel instances.
for k in [1,2,3,4,7,16,32,65]:
    path=route([(0,1)]*k)
    C,R=scan(path)
    assert len(set(C))==len(R)==1
    assert bound(path)==(9*k+1,10*k,10*k)
    assert price('future',path,k)==10*k
    gates=[]
    def op(x,y):
        gates.append(1)
        return 'w'+str(len(gates))
    out=build(path,op)
    assert len(gates)==10*k and len(out)==13*k+1
    print('parallel',k,'path bits',len(path),'rank floor, lower, paid',bound(path),'T(Y)',6**k)
g=route([(0,1)]*3+[(1,2)]*3)
assert bound(g)==(1656,1658,1659),bound(g)
print('two triples',bound(g))
save('defect.json',dict(cells=U,basis=B.cols,free=sorted(free.items()),shifted=sorted(shift.items()),
    q=q,signTest=test_sum(q),fifth=spoiler,rowControls=n,twoTriples=[g,bound(g)]))
