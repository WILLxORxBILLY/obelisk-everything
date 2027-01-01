"""Exact verification of the new many-class equality family."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from checks import check
from price import *
def verify(C,R,k):
    slots=coloring(C,R,Span,pack)
    assert len(slots)==len(R)+k
    result=[0]*len(C)
    for J,u in slots:
        assert len({C[i] for i in J})==len(J)
        for i in J:result[i]^=u
    assert result==[pack(row>>i&1 for row in R)for i in range(len(C))]
    return slots
def main():
    count=t=0
    for k in range(3,9):
        for g in range(1,k):
            # Include every nonzero nonheavy symbol as a double. This
            # checks the code algebra, including symbols beyond any route.
            r=g+2
            C=[1]*k+[1<<i for i in range(1,g+1)for _ in range(3)]
            C+=[u for u in range(1,1<<r)if u not in C for _ in range(2)]
            R=bits(C,r)
            verify(C,R,k)
            count+=1;t+=len(C)
    print('auxiliary algebra, all remaining symbols doubled',count,'codes and',t,'site assignments')
    for k in range(3,10):
        for g in range(1,k):
            edges=[(0,1)]*k+[(i,i+1)for i in range(1,g+1)for _ in range(3)]
            if g>=2:edges+=[(0,3)]*2
            else:edges+=[(2,3)]
            path=route(edges)
            C,R=scan(path)
            assert prices(path)[3:]==(k,k)
            slots=verify(C,R,k)
            if k==3 and g==2:
                print('path',path)
                print('columns, basis and slots',C,R,slots)
                print('full dimension, restricted dimension, floor, excess bounds',prices(path))
                assert prices(path)==(193747,6808,193702,3,3)
    print('PASS 35 actual paths with k=3..9')
    # Four dependent triples span three dimensions.
    p=route([(i,(i+1)%4)for i in range(4)for _ in range(3)])
    assert prices(p)[3:]==(3,3)
    print('four dependent triples',prices(p),verify(*scan(p),3))
    for k in range(3,8):
        C=[1]*k+[v for v in range(2,8) for _ in range(3)]+[v for v in range(8,32) for _ in range(2)]
        verify(C,bits(C,5),k)
    print('PASS all seven heavy directions plus 24 outside pairs for k=3..7')
    p=route([(i,(i+1)%4)for i in range(4)for _ in range(3)]+[(4,5)]*3)
    assert coloring(*scan(p),Span,pack) is None
    print('dependent-heavy refusal',prices(p))
    check(route([(0,1)]*3+[(1,2)]*3+[(2,3)]))
if __name__=='__main__':main()
