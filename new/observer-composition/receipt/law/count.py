"""Separate partition geometry, count forced answers without metadata, and price observations."""
from collections import Counter
from fractions import Fraction as F
from check import *
from struct import iter_unpack
def geometry(groups):
    hist=Counter(groups)
    H=Counter(hist.values());M=len(groups);p=F(1,M)
    v=F();z=F();A=F(4,147);D=F(6,7);u=1-2*p
    def R(u,v):return 3*((D+A*u)**2+A*(1-v))**2-64*A*(1-v)
    for mass,freq in H.items():
        V=p*(F(1,mass)-p);v+=V/p*mass*freq
        a=u*u+4*V
        plus=R(u,a)-R(u,u*u)
        minus=R(-u,a)-R(-u,u*u)
        assert minus-plus==96*D*A*A*u*V
        z+=(minus-plus)*mass*freq
    assert v+1==len(hist)
    if M!=2:assert 1+z/(96*D*A*A*u*p)==len(hist)
    return dict(classes=len(hist),bits=(len(hist)-1).bit_length(),areaPiUnits=int(v),meanDifference=str(z/M))
def audit_law(n):
    m=n*(n-2)//2;L=laws(n)
    cases=list(iter_unpack('<HHB%ds'%(6*m),(P/f'paths{n}.bin').read_bytes()))
    live=[0]*len(L);sig=[()]*len(L);proof=[nd(n)]*len(L);out=[]
    for j in range(2*m+1):
        if j:
            for i,(_,_,_,s) in enumerate(cases):
                u,v,a=s[3*j-3:3*j]
                live[i]=2*live[i]+(a&1)
                if a&2:
                    sig[i]+=((u,v),)
                    proof[i]&=bitset(n,wedge(n,u,v))
        out.append(dict(step=j,private=geometry(live),messages=geometry(sig),forced=sum(c.bit_count()==1 for c in proof)))
    assert all(row['forced']==0 for row in out[:-1]) and out[-1]['forced']==len(L)
    print('geometry',n,[(d['private']['classes'],d['messages']['classes']) for d in out])
    return out
if __name__=='__main__':
    out={n:audit_law(n) for n in [4,6]}
    out['balanced']=geometry([0,1])
    s=json.loads((P.parent/'priced/results.json').read_text())
    for k in ('path','sparse'):
        rows=s[k]['rows'];d=len(rows[0]['samples'])
        out[k]=[geometry([tuple(r['readings'][i] for i in r['samples'][:j]) for r in rows]) for j in range(d+1)]
        assert out[k][-1]['classes']==len(rows)
    (P/'geometry.json').write_text(json.dumps(out,indent=2)+'\n')
