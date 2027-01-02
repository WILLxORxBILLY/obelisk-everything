"""Dimension-free forward calibration. Native masks and exact integer amplitudes."""
from collections import Counter
from fractions import Fraction as F
from random import Random
import sys
from bank import V, here, axes, actors, profile
from calibration import J
from occurrence import rpc

assert __debug__
d=16
S=range(d)

def masks(exe):
    v=rpc(exe,here/'lift.obl')['values']
    inverse={profile(x):x for x in V}
    def label(side,i):
        return inverse[sum(x*v[side+str(x)][i] for x in axes)]
    out=[]
    for x in V:
        a,b=label('l',x),label('r',x)
        assert a in actors and b in actors and (a^b)==x
        out.append([(J[a][j][0],s*J[a][j][1]) for j,s in J[b]])
    return out

def exchange(m,r):
    # Exchange all complete slots. Exchange the low r-level factor of
    # the visible space on the residue. r divides sixteen if nonzero.
    base=m-r
    def call(s,j):
        if j<base:return j%d,j-j%d+s
        return s-s%r+j-base,base+s%r
    return call

def stats(m,mask,T):
    E=range(m)
    t={(s,j):T(s,j) for s in S for j in E}
    ti={b:a for a,b in t.items()}
    assert len(ti)==m*d
    def transfer(t,x):
        z=Counter()
        for (s,j),(a,b) in t.items():
            h,v=x[s]
            u,w=t[h,j]
            if a==u:z[w,b]+=v
        return z
    z=4*m*d*d*len(mask)
    back=p=g=0
    for x in mask:
        amp=Counter()
        for (s,j),(a,b) in t.items():
            h,v=x[a]
            w,f=t[h,b]
            if w==s:amp[f,j]+=v
        back+=4*sum(u*u for u in amp.values())
        c,e=transfer(t,x),transfer(ti,x)
        g+=4*sum(v*e[i] for i,v in c.items())
        p+=sum((c[i]+e[i])**2 for i in c.keys()|e.keys())
    assert 0<=back==g<=p<=z
    h=min(m%d,(-m)%d)
    assert m*(z-p)*d*d>=h*(d*d-h*h)*z
    return F(g,z)

def test(exe):
    mask=masks(exe)
    assert all(J[1][a]==(i,-v) for i,(a,v) in enumerate(J[1]))
    assert all(J[1][J[2][i][0]][1]*J[2][i][1]==
               -J[2][J[1][i][0]][1]*J[1][i][1] for i in S)
    for k in range(3):
        for r in [0,1,2,4,8]:
            m=k*d+r
            if m:
                g=stats(m,mask,exchange(m,r))
                assert m*(1-g)==F(r*(d*d-r*r),d*d)
                if m==17:assert g==F(4097,4352)
    for k in range(1,5):
        m=k*d
        g=stats(m,mask,lambda s,j:(s,j) if j>=m-d else (j%d,j-j%d+s))
        assert 1-g==F(255,256*k)
    rng=Random(20270102)
    for m in range(1,33):
        cells=[(s,j) for s in S for j in range(m)]
        perm=cells[:]
        rng.shuffle(perm)
        rand=dict(zip(cells,perm))
        stats(m,mask,lambda s,j:rand[s,j])
    for x in range(101):
        c=F(10000-x*x,10000+x*x)
        s=F(200*x,10000+x*x)
        # For T=(U x I) SWAP the visible map is U after two calls.
        # Recover g from its trace and the trace of the square T²=U x U.
        u=[[c*int(i==j)+s*v*int(i==a) for j,(a,v) in enumerate(J[1])] for i in S]
        assert all(sum(v*v for v in row)==1 for row in u)
        g=(sum(u[i][i] for i in S)/d)**2
        tr2=sum(u[i][i]*u[j][j] for i in S for j in S)/(d*d)
        assert 1-g==s*s and tr2==g
    print('tracial echo, 256 grade masks from charged pairs, direct and transfer traces coincide in 50 devices')
    print('14 sharp sizes including m=17 score 4097/4352, 4 bad slots, 32 random permutations')

if __name__=='__main__':test(sys.argv[1])
