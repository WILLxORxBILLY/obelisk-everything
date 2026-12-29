"""All maps preserving the four-port table, with no linearity assumed.
Every such map sends the four unit profiles to a symplectic basis. Its
values elsewhere are recovered by testing against those images.
"""
from itertools import product
from collections import Counter
import json
assert __debug__

V=range(16)
basis=[1,2,4,8]
def b(i,j):
    return sum(((i>>u)&1)*((j>>(u^1))&1) for u in range(4))%2

B=[[b(i,j) for j in V] for i in V]
def row(i,refs):return tuple(B[i][t] for t in refs)
def turn(i,w):return w^i if B[i][w] else w
a,b0,z,d=basis
x,y=a,a^z
target=[turn(y,turn(x,w)) for w in V]
other=[turn(z,u) for u in target]
probes=[w for w in V if B[z][w]]
counts=Counter()
accepted=[]
for images in product(V,repeat=4):
    counts['basis_image_assignments']+=1
    if any(B[i][j]!=B[i0][j0] for i,i0 in zip(basis,images) for j,j0 in zip(basis,images)):continue
    decoder={row(i,images):i for i in V}
    assert len(decoder)==16
    u=[decoder[row(i,basis)] for i in V]
    assert all(B[u[i]][u[j]]==B[i][j] for i in V for j in V)
    counts['all_isometries']+=1
    if B[d][u[d]]: counts['hit_on_one_reference_without_menu']+=1
    if u[d]==target[d]: counts['correct_at_one_reference_without_menu']+=1
    if all(u[i]==target[i] for i in V if i not in probes):counts['agree_on_silent_half']+=1
    if not all(u[i] in (i^x,i^y) for i in probes):continue
    counts['meet_two_candidate_condition']+=1
    hits=sum(B[w][u[w]] for w in probes)
    accepted.append(dict(images=images,hits=hits,action=u))
    assert u in (target,other) and hits in (0,8)
    if B[d][u[d]]:
        counts['also_hit_at_d']+=1
        assert u==target
assert counts['all_isometries']==720
assert len(accepted)==2 and sorted(t['hits'] for t in accepted)==[0,8]
assert counts['also_hit_at_d']==1
print(json.dumps(dict(status='PASS',basis='a=1 b=2 c=4 d=8. x=a, y=a+c, z=c. Output masks indexed by input 0 through 15.',counts=counts,accepted=accepted),indent=2))
