"""Integer moment search. Each triple is (wall row, wall column, signed count)."""
from itertools import combinations, permutations
import json

def z(i):return (-1)**i*(2*i+1)
def cycle(a,b):
    return [(x,b[(i+u)%len(a)],u)for i,x in enumerate(a)for u in [1,-1]]
def test(D,u,v):
    return sum(w*(z(a)**u*z(b)**v+z(a)**v*z(b)**u)for a,b,w in D)
def order(D):
    q=sum(w for _,_,w in D if w>0)
    for d in range(4,2*q+3,2):
        for i in range(1,d//2+1):
            j=d-i-2*(i%2)
            if j>=i and test(D,i,j):return d
    raise ArithmeticError('zero or bound failure')
def control():
    for n in range(6,23):
        for a in combinations(range(n),3):
            if a[-1]!=n-1:continue
            for b in permutations(range(a[1]+1),3):
                D=cycle(a,b)
                if all(i>=j for i,j,w in D) and not test(D,2,2) and test(D,1,1):return D
    raise ArithmeticError
def four():
    return [(a,b,w)for w,t in [(1,[0,2,0,1]),(-1,[1,0,2,0])]for a,b in enumerate(t,1)]
if __name__=='__main__':
    assert __debug__
    cases={'two':[(2,0,1),(3,1,1),(2,1,-1),(3,0,-1)],
           'three':cycle([2,7,12],[0,1,2]),'four':four(),'parity':control()}
    for k,D in cases.items():
        for u in (0,1):
            assert all(sum(w for *p,w in D if p[u]==x)==0 for x in {e[u] for e in D})
        assert all(a>=b for a,b,w in D)
    assert [order(d)for d in cases.values()]==[4,6,8,4]
    assert test(four(),3,3)==73728
    print(json.dumps({k:dict(D=d,order=order(d),tests={f'{u}{v}':test(d,u,v)
          for u,v in [(1,1),(2,2),(1,3),(2,4),(3,3),(1,5),(2,6),(4,4)]})for k,d in cases.items()},indent=1))
