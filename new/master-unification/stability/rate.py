"""One-sided rational bounds. No binary floating point enters a certificate."""
from fractions import Fraction as Q
from math import isqrt,ceil
import argparse,json
from pathlib import Path
assert __debug__
def root(x,up=False):
    scale=10**30
    a=isqrt(x.numerator*scale**2//x.denominator)
    y=Q(a,scale)
    return y+Q(1,scale) if up and y*y<x else y
def log_upper(x):
    # ln x = 2 atanh((x-1)/(x+1)), first reduce to [1,2].
    assert x>=1
    j=0
    while x>2:x/=2;j+=1
    def series(a):
        z=(a-1)/(a+1)
        return 2*(sum(z**k/k for k in range(1,50,2))+z**51/(51*(1-z*z)))
    return series(x)+j*series(Q(2))
def c(x,up):return 2*root(x*(1-x),up)
def cert(h,f,eps,target=Q(1,100),xi=Q(0),margin=None):
    d,n=16,8
    assert 0<target<1 and 0<=eps and 0<=xi<=1
    if margin is None:
        assert 0<=h<=1 and 0<=f<=1
        mu=(1-eps)*(1-c(h,True))-n*(1-f)
    else:
        h=Q(15,16)+margin
        assert Q(0)<margin<=Q(1,16)
        mu=(1-eps)*(1-c(h,True))-1+c(Q(15,16),False)
    out={'h':str(h),'eps':str(eps),'xi':str(xi),'mu_lower':str(mu),'target':str(target)}
    if h<=Q(15,16):return out
    # The guard modifies the service and needs its own per-label, per-public-bit defect.
    delta=16*h-15
    g=delta/16*(1-(1-delta)/8)**2
    loss=1-(1+eps)*(1-3*g/4)
    if loss>0:
        # -ln(1-x) >= x+x²/2+x³/3
        a=loss+loss**2/2+loss**3/3
        out.update(guard_loss=str(loss),guard_calls=ceil(2*log_upper(d/target)/a))
    if mu<=0 or 7*eps>=1:return out
    B=[Q(0)]
    for k in range(1,8):
        z=root(Q(min(k,8-k),16))-root(1-h,True)
        if z<=0:return out
        B.append((1-(k-1)*eps)*z**2/2-k*xi)
    B.append(min((1-7*eps)/4,mu**2/8)-16*xi)
    if min(B[1:])<=0:return out
    w=[Q(1)]*9
    for k in range(7,0,-1):
        w[k]=w[k+1]+(B[8]+k*eps*w[k+1])/B[k]
        assert w[k]*B[k]-w[k+1]*(B[k]+k*eps)==B[8]
    C=sum(w[1:])
    gamma=B[8]/C;A=C/w[1]
    # Keep the public receipt short, with downward gamma and upward prefactor.
    gamma=Q(int(gamma*10**32),10**32)
    if not gamma:return out
    A=Q(ceil(A*10**12),10**12)
    out.update(gamma_lower=str(gamma),A_upper=str(A),calls=ceil(log_upper(d*A/target)/gamma),
               cuts=[str(z) for z in B[1:]])
    return out
def cases(write):
    rows={}
    for name,h,f,e,xi in [
        ('perfect','1','1','0','0'),('at boundary','1','7/8','0','0'),
        ('small margin','1','.88','0','0'),('biased','1','.95','.01','0'),
        ('uncertain','.99','.96','.01','.00001'),('shifted failure','1','.88','.05','0'),
        ('guard only','.99','0','.01','0')]:
        rows[name]=cert(Q(h),Q(f),Q(e),xi=Q(xi))
    for margin,e in [('.00053375','0'),('.00053375','.002'),('.02','.001'),('.02','.01'),('.04','.005'),('.05','.01')]:
        rows['D='+margin+', eps='+e]=cert(None,None,Q(e),margin=Q(margin))
    for name,row in rows.items():
        print(name,'gamma ≥',row.get('gamma_lower','-'),'plain',row.get('calls','-'),'guarded',row.get('guard_calls','-'))
    assert 'calls' not in rows['at boundary'] and 'calls' not in rows['shifted failure']
    assert 'calls' in rows['uncertain'] and 'calls' in rows['D=.00053375, eps=.002']
    for e in (Q(0),Q(1,100),Q(1,10)):
        for i in range(1,63):
            delta=Q(i,1000)
            m=cert(None,None,e,margin=delta)
            if 'calls' not in m:continue
            for j in range(100):
                h=Q(15,16)+delta+(Q(1,16)-delta)*j/100
                # All joint parameter choices have at least the advertised margin.
                assert (1-e)*(1-c(h,True))-1+c(h-delta,False)>=Q(m['mu_lower'])
    print('joint score-fidelity envelopes, rational weight recursions and threshold controls PASS')
    raw=json.dumps(rows,indent=1)+'\n'
    if write:Path('rates.json').write_text(raw)
    assert Path('rates.json').read_text()==raw
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--write',action='store_true')
    parser.add_argument('--point',nargs=5,type=Q,metavar=('h','f','eps','target','xi'))
    a=parser.parse_args()
    if a.point:print(json.dumps(cert(*a.point),indent=1))
    else:cases(a.write)
