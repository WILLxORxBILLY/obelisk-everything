"""Rational checks for conclusive control and the exterior packet."""
from fractions import Fraction as F
from pathlib import Path
import json,sys
def controls():
    # Coordinates of all real 2 by 2 matrices as row-major lists. Y is iJ.
    I=(1,0,0,1);X=(0,1,1,0);J=(0,-1,1,0);Z=(1,0,0,-1)
    def mul(a,b):
        return tuple(sum(a[2*i+r]*b[2*r+j] for r in range(2))for i in range(2)for j in range(2))
    def flip(a):return tuple(-x for x in a)
    # These basis tests extend complex linearly. Conjugations are diagonal on this basis.
    def signs(a):
        return tuple(1 if mul(a,b)==mul(b,a) else -1 if mul(a,b)==flip(mul(b,a)) else 0 for b in (X,J,Z))
    assert list(map(signs,(I,X,J,Z)))==[(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)]
    assert all(sum(a*b for a,b in zip(I,v))==0 for v in (X,Z))
    # Equal mixture of I, X and Z is the physical 1/3 transpose operation.
    assert [sum(x) for x in zip(*map(signs,(I,X,Z)))]==[1,-1,1]
    tests=0
    for i in range(1,13):
        for j in range(i):
            p=F(i,12);q=F(j,12);z=(p-q)/p
            assert p*(1-z)==q and 1-p+p*z==1-q
            for l in range(13):
                c=F(l,12)
                # Effect of inconclusive outcome in the input basis
                # of two program vectors. Check its full 2x2 Gram.
                det=(1-z)**2-c*c
                assert (det>=0)==(c<=q/p)
                tests+=1
    assert 1-F(1,4)/F(3,4)==F(2,3)
    # Explicit channel E_ij -> E_ij for pairs inside one sent block.
    # Remaining inputs go to basis zero. Only equal input/output
    # matrix units contribute to maximally entangled fidelity.
    rows=[]
    for d in (1,2,4,8,16):
        D=16;k=4;h=min(k,D//d)
        c=0
        for i in range(D):
            for j in range(D):
                y=None
                if i//d==j//d<h:y=(i,j)
                elif i==j and i>=h*d:y=(0,0)
                c+=y==(i,j)
        f=F(c,D*D)
        assert f==min(1,F(d,D),F(k*d*d,D*D))
        rows.append([d,str(f),str(1-f) if D<=k*d else None])
    return dict(programTests=tests,exterior=rows)
if __name__=='__main__':
    data=controls()
    f=Path('certificates/program.json')
    s=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:f.write_text(s)
    assert f.read_text()==s
    print(data)
