"""Finite checks for the common instrument obstruction, sections 30.30-36."""
from itertools import combinations, product
from math import comb
import weyl as w
def main():
    ais=[[[8],[7,1],[6,2]],[[7,1],[6,1,1]],[[8],[6,2],[4,4]],[[7,1],[5,3]]]
    assert {tuple(p) for p in w.part(7) if w.irrep(p)[0]<=8}=={(7,),(6,1),(2,1,1,1,1,1),(1,)*7}
    for n,d in [(6,2),(8,13)]:
        assert all(p in [[n],[n-1,1],[2]+[1]*(n-2),[1]*n]
                   for p in w.part(n) if w.irrep(p)[0]<=d)
    # Sum over transpositions has known scalar c2, its square is
    # choose(n,2) identity + twice the double class sum + three times the
    # 3-cycle class sum. Sum of squared Jucys-Murphy elements gives the
    # last class sum plus choose(n,2) identity.
    def two(p):
        n=sum(p)
        cont=[j-i for i,k in enumerate(p)for j in range(k)]
        dim=w.irrep(p)[0]
        cls=3*comb(n,4)
        a=dim*(sum(cont)**2+2*comb(n,2)-3*sum(x*x for x in cont))
        assert a%(2*cls)==0
        return a//(2*cls)
    tr=[sum(map(two,ps)) for ps in ais]
    assert tr==[8,4,7,7]
    good=[]
    for j,ps in enumerate(ais):
        pairs=list(map(w.irrep,ps))
        for signs in product([-1,0,1],repeat=len(pairs)):
            d,t=(sum(x[k]*(1+(s==0)) for x,s in zip(pairs,signs))for k in (0,1))
            if d>=70 or t!=sum(x[0]*s for x,s in zip(pairs,signs))or 120*t%d:continue
            good.append((j,d,t,signs))
    assert good==[(0,35,21,(1,0,1)),(1,28,14,(-1,1)),(2,50,20,(0,1,0))]
    neg=[sum(len(set(v)&{0,1})==1 for v in combinations(range(8),r))//(1+(r==4)) for r in (2,4)]
    assert neg==[12,20]
    assert all(d-2*sum(neg)<min(tr[:2])+min(tr[2:]) for d in range(63,70))
    pairs=[sum(1<<i for i in s)for s in combinations(range(8),2)]
    assert not any(all(a^b in pairs for a,b in combinations(t,2))and
                   (t[0]^t[1]^t[2]) in pairs for t in combinations(pairs,3))
    assert 34*3<4*28
    # Branching and tensor controls. The {4,4} type restricts to {4,3},
    # whose dimension agrees with {5,2}, but whose character differs.
    assert w.irrep([4,4])[0]==w.irrep([4,3])[0]==w.irrep([5,2])[0]==14
    assert abs(w.irrep([4,3])[1])!=abs(w.irrep([5,2])[1])
    for n in [7,8]:
        assert (n-1)**2==sum(w.irrep(q)[0]for q in ([n],[n-1,1],[n-2,2],[n-2,1,1]))
    # Actions of GL(3,2), generated here by a 3-cycle and one shear.
    def group(gens):
        l=[tuple(range(8))]
        for a in l:
            for b in gens:
                z=tuple(b[i]for i in a)
                if z not in l:l.append(z)
        return l
    def group_shift(u,v):
        return group([tuple(((i//4)|((i*2)&7))^u for i in range(8)),
                      tuple((i^((i&2)//2))^v for i in range(8))])
    sizes=set()
    for u,v in product(range(8),repeat=2):
        g=group_shift(u,v)
        if len(g)==168:
            parts=w.parts(range(8),[lambda i,b=b:b[i]for b in g])
            sizes.add(tuple(map(len,parts)))
    assert {tuple(sorted(s))for s in sizes}=={(1,7),(8,)}
    assert 2*(69**2+134)==9790
    print("Common effect. Four restriction rows",good,"double transpositions",tr)
    print("Pair triangle, 14 vs 14, affine GL3 orbits 1+7 or 8, horizon 9790.")
if __name__=='__main__':main()
