"""Independent ordered-pair reader in physical units, including the diagonal."""
from fractions import Fraction as Q
from math import comb
import csv,json
assert __debug__
def check(s):
    h=s["h"];H=s["runs"]
    assert h==18 and len(H)==h+1
    for i,w in enumerate(H):
        assert len(w)==26 and all(type(n)==int and n>=0 for n in w)
        assert sum(w)==comb(h,i)*2**(h-i)
    a=[Q(sum(v*3**k for k,v in enumerate(reversed(r))),7**h) for r in zip(*H)]
    traces=list(map(Q,s["traces"]))
    b=[traces[int(i>=10)] for i in range(26)]
    assert min(a)>0 and min(b)>0 and sum(a)==sum(p*t for p,t in zip(a,b))==1
    x=[list(map(Q,v)) for v,_ in s['core']+s['exterior']]
    assert len(x)==26 and all(2*sum(u*u for u in v)>1 for v in x)
    # tr(xy)/4 is the mean of conjugate roots or of two positive roots.
    # On opposite real rows both roots may also be negative.
    sites=[(p,t,v,t*t*(2*sum(z*z for z in v)-1)/16) for p,t,v in zip(a,b,x)]
    T=Q(0);R=Q(0)
    for p,t,v,e in sites:
        for q,u,w,f in sites:
            c=t*u*(1+2*sum(z*y for z,y in zip(v,w)))/16
            if c*c>e*f:
                R+=4*p*q*(2*c*c-e*f)
                T+=16*p*q*c*c
            else:
                R+=4*p*q*e*f
                T+=16*p*q*e*f
    assert R-T/4==Q(s['S']) and T==Q(s['T'])
    return R-T/4,T
for key,s in json.load(open('decoder.json')).items():
    S,T=check(s)
    r,=[r for r in csv.DictReader(open('examples.csv')) if r['h']=='18' and r['offset']==key]
    assert S==Q(r['S']) and T==Q(r['T']) and T<=Q(9,80)+Q(r['delta'])
    print('Decoder',key,'all 26 probabilities and 676 ordered matrix products matched')
assert Q(121,1072).denominator==1072 and all(u%10%2 for u in (1,7,49,343))
print('Parity and denominator controls passed')
