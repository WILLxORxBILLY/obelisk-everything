"""Independent checks of schedule witnesses and signed lifts in the original basis."""
import json
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from solve import *
D=main()
W=[[0,8,16,24],[0,4,8,12,20],[0,5,8,10,12,13],[0,1,2,3,4,7,8]]
from subprocess import check_output
signal=''.join(str(dot(x,142)) for x in A)
if len(sys.argv)>1:
    assert check_output([sys.argv[1]],input=(signal+'\n').encode())==Path('cover.log').read_bytes()
def census(w):
    h=Counter(next(j for j in w if signal[(i+j)%512]=='1')for i in range(512))
    return dict(path=w,first=sorted(h.items()),raw=len({j+k for j in w for k in (4,2,8,3)}))
def signed(n,c):
    def parity(x,y):
        return (dot(x,y)+sum(dot(y&((1<<i)-1),B[n][i])for i in range(n)if (x>>i)&1))%2
    def times(U,V):
        R=Counter()
        for x,a in U.items():
            for y,d in V.items():
                R[x^y]+=a*d*(-1)**parity(x,y)
        return {x:z for x,z in R.items()if z}
    g,h=c['G'],c['H']
    for t in [*g,*h]:
        assert parity(t,t)==int(t in g)
    # Frame-specific extension with all resident squares negative.
    for F in frames(n):
        for t in [*g,*h]:
            u=[i for i in F if dot(t,i)]
            assert reduce(xor,u)==t
            assert (len(u)+sum(b(n,i,j)for i,j in C(u,2)))%2==int(t in g)
    count=0
    for f in c['F']:
        a,d=f['actors']
        for z in (0,h[f['center']]):
            for signs in product([1,-1],repeat=4):
                P,Q=[{h[i]^z:signs[j*2+l]for l,i in enumerate(c['V'][k])}for j,k in enumerate((a,d))]
                assert times(P,P)==times(Q,Q)=={0:-2 if z else 2}
                U=times(P,Q)
                assert len(U)==4 and U=={k:-v for k,v in times(Q,P).items()}
                count+=1
    return count
print(json.dumps(dict(schedules=[census(w)for w in W],signed=[signed(n,c)for n,c in zip([6,8,8],D['chart'])]),indent=1))
