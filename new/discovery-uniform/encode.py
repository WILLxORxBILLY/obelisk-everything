from fold import *
from history import H,Core,dump,native
from relation import read,extract
import os
D,shift,idle=extract(read(os.environ['F']))
A=[x for x,r in enumerate(D) if any(r)]
p=find(A,10);print(p,flush=True)
# Affine lower bound, no assumption of exact key readout needed.
G=set(range(1,1024))-{x^y for x in A for y in A if D[x]!=D[y]}
assert len(G)==104 and not any(x^y in G for x in G for y in G)
# Independent full verification of triple filter by sorting the actual fibres.
K=list(spaces(A,10));assert len(K)==1024
for k in K:
    L=basis(k,10)
    tags=sorted(at(L,x) for x in A)
    assert all(x!=y for x,y in zip(tags,tags[2:]))
Z=[key(p,x) for x in A]
assert len(set(Z))==231 and len(set(8*z+j for z in Z for j in range(8)))==1848
def word(m):
    names=['x'+str(i) for i in range(10) if m>>i&1]
    v=names[0]
    for u in names[1:]:v=f'other({v},{u})'
    return v
u,v,w=p['product']
s=H+f'read target = {A}\n'
for i in range(10):s+=f'read x{i} = {[(x>>i)&1 for x in A]}\n'
for i,m in enumerate(p['rows']):s+=f'z{i} = {word(m)}\n'
s+=f'z7 = other({word(w)},change({word(u)},{word(v)}))\n'
s+='prove covers([z0,z1,z2,z3,z4,z5,z6,z7],target)\n'
s+='refute covers([z0,z1,z2,z3,z4,z5,z6],target)\n'
s+=f'wrong = {word(w)}\nrefute covers([z0,z1,z2,z3,z4,z5,z6,wrong],target)\n'
s+='read nil = '+str([0]*len(A))+'\n'
for j in range(8):
    s+=f'error{j} = other(z{j},{[(z>>j)&1 for z in Z]})\nprove force(nil,0,error{j},0)\n'
native('One',s)
core=Core();r=core('repair',records=[z&127 for z in Z],targets=A,probes=[[(x&w).bit_count()%2 for x in A],[z>>7 for z in Z]])['repair']
core.close();assert r['minimum']==1
dump('repair.json',r)
bad=next((x,y) for x in A for y in range(1024) if not any(D[y]) and key(p,x)==key(p,y))
assert all(any(D[x]!=D[x^v] for x in A) for v in range(1,1024))
dump('one.json',dict(plan=p,keys=A,encoding=Z,invalid=bad,safe=sorted(G),kernels=K))
print('forbidden merger',bad)
