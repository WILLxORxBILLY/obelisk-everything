"""Raw comparison on two links of a partially joined pair."""
import sys
sys.path.insert(0,'../triangle-decoder')
from ports import B, Q, graph, signed, sign, project, product, times, mul, anti, basis

# Input ports A=[0..3], U=[4..7], V=[8..11], C=[12..15].
M=[(i,4+i,0) for i in range(4)]+[(8+i,12+i,0) for i in range(4)]
J=[B(4+i,8+i) for i in range(4)]
assert times(J)==times((Q(1),Q(2)))
def initial(a,c,k,l):
    G=graph(M,{0:a,1:a,2:c,3:c})
    for g,b in zip(J,[k,l]):
        assert sign(G,g) is None
        G=project(G,signed(g,b))
    assert sign(G,mul(J[2],J[3]))==a^c^k^l
    assert sign(G,J[2]) is None
    return G
def apply(G,w):
    return [signed(v,anti(w,v)) for v in G]
def port(p):return (sum(1<<x for x in p),0)
A=[0,1,2,3]
T=[14,15,10,11]
K=[12,13,6,7]
edges=[(0,12),(1,13),(2,14),(3,15),(6,10),(7,11)]
def target(a,t,k,l):
    # Find edge signs by enumerating all matchings on this fixed set of edges.
    for b in product((0,1),repeat=6):
        G=[signed(B(*e),s) for e,s in zip(edges,b)]+[signed(J[0],k),signed(J[1],l)]
        for p,h in zip((A,T,K),(a,t,a^t)):
            if sign(G,port(p)) not in (None,h):break
            G=project(G,signed(port(p),h))
        else:yield b,G
def same(G,H):
    return len(basis(G))==len(basis(H))==8 and all(sign(G,v)==0 for v in H)
for k,l in product((0,1),repeat=2):
    G=initial(0,0,k,l)
    # One endpoint sign correction independent of a,t. Permit an extra
    # spectator to implement an odd number of flips.
    for w in [0]+[1<<i for i in T+K]+[(1<<i)|(1<<j) for i in T for j in K]:
        matches=[b for b,V in target(0,0,k,l) if same(apply(G,(w,0)),V)]
        if matches:break
    assert matches
    b=matches[0]
    for a,t in product((0,1),repeat=2):
        H=initial(a,a,k,l)
        F=apply(apply(H,J[2] if t else (0,0)),(w,0))
        V=dict(target(a,t,k,l))[b]
        assert same(F,V)
        assert not same(apply(F,J[2]),V)
    print('tags',k,l,'flip',w,'matching signs',b)
    for a in (0,1):
        G=initial(a,1-a,k,l)
        for h in (0,1):
            V=project(G,signed(J[2],h))
            assert sign(V,J[3])==h^1^k^l
            assert sign(V,Q(0))==a
            # Opposite outer endpoints are now paired with the four join signs.
            W=[signed(B(i,12+i),s) for i,s in enumerate((k,l,h,h^1^k^l))]
            W=project(W,signed(Q(0),a))
            assert all(sign(V,g)==0 for g in W)
print('16 equal and 16 unequal frames verified')
