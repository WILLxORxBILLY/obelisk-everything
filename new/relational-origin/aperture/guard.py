"""Check every eligible subset, every automorphism, every unpaid back edge on stationary inputs."""
from twins import C,T,V,L,b,add,hits,iso,edges
from native import wanted
from omit import step
from itertools import combinations
from math import factorial
def subsets(A):
    for n in range(len(A)+1):yield from combinations(A,n)
def main():
    for F in C,T:
        X=list(iso(F,F))
        M={}
        paths=calls=edgesbad=0
        for D in subsets(F):
            p=add(D)
            R,U,G=wanted(F,p,255^p)
            assert set(R)==set(D)
            assert not D or G
            left=p^add(G)
            assert set(wanted(F,left,255^left)[2])==set(D)-set(G)
            M[frozenset(D)]=[set(U),set(G)]
        for g in X:
            fn=dict(zip(F,g)).__getitem__
            for D,(U,G) in M.items():
                assert M[frozenset(map(fn,D))]==[set(map(fn,U)),set(map(fn,G))]
        for x in V:
            if L[x]!=x or not x:continue
            A=hits(F,x)
            paths+=factorial(len(A))
            for accepted in subsets(A):
                s=add(accepted)
                p=x^s
                R,U,G=wanted(F,p,s)
                assert set(R)==set(A)-set(accepted)
                assert M[frozenset(R)]==[set(U),set(G)]
                for v in F:
                    a,d=step((v,v),(p,s))
                    assert a^d==x and (d^s)==(v if v in A else 0)
                    assert b(L[v],s)==int(v in accepted)
                    if v in accepted and R:
                        # Admit this single inverse. Its forward return was already allowed.
                        assert v in wanted(F,a,d)[0] and step((v,v),(a,d))==(p,s)
                        edgesbad+=1
                    calls+=1
        print(edges(F),'edges |',len(X)*256,'equivariance tests |',paths,'singleton schedules counted |',
              calls,'local moves tested |',edgesbad,'individual inverses defeat completion')
    for x in (23,255):
        print('Launch',x,'| eligible common pins',sorted(set(hits(C,x))&set(hits(T,x))))
    assert add([1,2,4])==7 and b(7,16)==1 and 7^16==23
    assert all(b(23,v) for v in (1,2,4,7,16))
    print('Same live cut (16,7) after three cube transfers or one dense transfer')
if __name__=='__main__':main()
