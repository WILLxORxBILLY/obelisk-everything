"""Check every past subspace against the mandatory chain and both real readings."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from stream import *
from collections import Counter
def test(b):
    U=sizes(b); hist=Counter()
    standard=[1<<i for i in range(b)]
    invert=lambda v:sum(((v>>i)&1)<<(b-1-i)for i in range(b))
    seen=set()
    for k in range(U[b,0]):
        A=unpack(b,k,U)
        past=[x^y for x,y in zip(standard,A)if x!=y]
        B=start(b)
        raw=[Span(cols(0,b+1,j))for j in [0,1]]
        for x in past:
            B,z=advance(B,invert(x))
            assert z
            for j,R in enumerate(raw):
                for v in cols(x,b+1,j):R.add(v)
        flags=tuple(int(B[b-1-i]==1<<(b-1-i))for i in range(b))
        hist[flags]+=1
        if len(past)==1:
            v=past[0]
            assert [j for j,g in enumerate(flags)if not g]==[v.bit_length()-1]
            assert [x for x in range(1,1<<b)if not mix(A,x)]==[v]
            seen.add(v)
        for x,g in zip(standard,flags):
            A,d=advance(A,x)
            assert g==d
            for j,R in enumerate(raw):
                assert [int(R.add(v))for v in cols(x,b+1,j)]==[g]*(1+j)+[0]*(7-j)
    assert seen==set(range(1,1<<b))
    assert len(hist)==2**b
    for w,t in hist.items():assert t==1<<sum(sum(w[:i]) for i,g in enumerate(w)if not g)
    assert max(hist.values())==1<<(b*b//4)
    print('b, intersections, legal classes, maximum fibre',b,U[b,0],len(hist),max(hist.values()))
    return {''.join(map(str,w)):t for w,t in sorted(hist.items())}
save('flags.json',{str(b):test(b)for b in range(1,7)})
