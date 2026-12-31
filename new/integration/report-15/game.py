"""Rational decision curves and rigorous quantum clock witness. No numerical solver on replay."""
from panel import *
from fractions import Fraction as F
from flint import acb,acb_mat,arb,ctx
ctx.prec=240
def dag(x):return x.conjugate().transpose()
def unknown():
    c=[arb(a)/10**8 for a in json.loads(Path('certificates/phase8.json').read_text())]
    w=c[:8];v=c[8:16];z=c[16:]
    assert len(z)==32
    A=acb_mat([[acb(z[4*j+2*k],z[4*j+2*k+1]) for k in range(2)] for j in range(8)])
    D=dag(A)*A
    assert D.det().real>0
    P=A*D.inv()*dag(A)
    errors=[]
    for t in range(37):
        X=acb_mat([[v[j]*acb(0,-t*w[j]).exp()] for j in range(8)])
        s=(dag(X)*P*X)[0,0].real/sum(x*x for x in v)
        error=1-s if t<6 else s
        assert 0<error<arb(9)/50
        k=int((error*10**16).floor().unique_fmpz())
        assert k<error*10**16<k+1
        errors.append([k,k+1])
    return errors
def score(d,r,m=64):
    return min(((1-r)*d+r)/m, (m-1-(m-2)*r)/(m-1+r))
def joint():
    e=F(2,11);s=1-e
    assert s/(2*e)+6*s>7
    assert s/(2*e)+1+6*(s-2*e)/(4*e)==7
    assert 1-2*e>0 and 2*e<1
    # Separate periods 1,2 from all others in the small-atom proof.
    for w in [0,F(1,7),1-4*e,2*e]:
        h=max(1-w,4*e)
        assert min(6*s/h,1+6*(s-w)/h)>=7-s/(2*e)
    assert 37>math.comb(9,2)
    assert F(43,11)/10>(1+36*2*e)/37
    # Bound on the largest eigenvalue of the finished average.
    upper=F(7714,10000)
    assert upper**2>1-(1-2*e)**2
    a=(1+5*upper)/6
    L=s+1+(s-a)/(1-a)
    assert s>a and L>F(18,10)
    return {str(m):dict(Classical=42*m,quantumLower=6*math.ceil(m*L),
                 quantumUpper=18*m,quarterUpper=18*math.ceil(F(11*m,12)),
                 unknownQuantumUpper=48*m,unknownClassicalUpper=222*m) for m in [1,63,64,946]}
def run():
    errors=unknown()
    print('Unknown-start eight-dimensional return sector, all 37 certified errors below 9/50, max numerator',max(y for x,y in errors),'over 10^16')
    table={}
    for k in range(101):
        r=F(k,100)
        row=[score(d,r) for d in range(1,65)]
        assert row[-1]==F(63-62*r,63+r)
        for j,s in enumerate(row[:63],1):
            assert s==((1-r)*j+r)/64
            # Fourier frame complement and no-event amplitude.
            assert s==(1-r)*(j-s)/63+r*(1-s)/63
            assert 0<=s<=1 and s<=(j-s)/63<=1
        table[k]=[str(f) for f in row]
    M=joint()
    assert sum(len(x) for x in table.values())==6464
    save('game',dict(scores=table,joint=M,clockErrors=errors))
    print('6464 rational tap games. Coupled prices',M['64'])
if __name__=='__main__':run()
