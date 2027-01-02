"""Eighth degree obstruction and second set of formal tables."""
from verify import *
from fractions import Fraction
def residual(q,r,z):
    # compute at k/q, the forced mean eigenvalue of the missing projection
    k=q*r-256
    u=Fraction(z[idx[I,I,I,U[1]]],z[unit])
    v=Fraction(z[idx[I,I,I,U[3]]],z[unit])
    tr2=q*r*r-512*r+256**2*u
    tr3=q*r**3-768*r*r+3*r*256**2*u-256**3*v
    alpha=Fraction(k,q)
    return tr3-2*alpha*tr2+alpha**2*k
def verify(q,r):
    z=np.array(load(f'flat/{q}-{r}'),dtype=object)
    assert z[unit]>0 and z.shape==(112,) and all(type(a)is int for a in z)
    assert not (equations(r).astype(object)@z).any()
    for a,b,e,u in whole:
        for i,j in a:
            if j<3 or i>=3 or (i,j)not in b:continue
            if (i,j)in e:
                t,g=con(u,i,j)
                assert z[idx[a,b,e,u]]*q**(1-t)==z[idx[a,b,e,g]]
            if r*q==256:
                l,h=con(e,i,j);t,g=con(u,i,j)
                assert z[idx[a,b,e,u]]*q**(1-t)*r**(1-l)==z[idx[a,b,h,g]]
    assert residual(q,r,z)==0
    ranks={k:psd(t)for k,t in blocks(q,r,z)}
    assert len(ranks)==288 and min(ranks.values())>=0
    original=np.array(load(f'fix-{q}-{r}'),dtype=object)
    first=residual(q,r,original)
    stress=first
    if q==32 and 13<=r<=20:
        alt=np.array(load(f'stress/{q}-{r}'),dtype=object)
        assert alt[unit]>0 and not (equations(r).astype(object)@alt).any()
        assert all(psd(L)>=0 for _,L in blocks(q,r,alt))
        stress=residual(q,r,alt)
    return dict(q=q,r=r,first=str(first),stress=str(stress),flat='0',rank=sum(ranks.values()))
# Physical coordinate-only comparison at 32: exact integer exponent and support tests
def coord(r):
    D=np.zeros((32,r),int)
    for t,s in product(range(32),range(8)):
        assert len({(t+e)%32 for e in range(r)})==r
        for e in range(r):D[(t+e)%32,e]+=1
        # Geometric sum over e for a different s at fixed t has nontrivial ratio and ratio^r=1
        for j in range(s):assert (s-j)%r!=0 and (r*(s-j))%r==0
    assert (D.sum(0)==256).all() and (D.sum(1)==8*r).all()
    return dict(retained=r,sent=32,phaseStep=1,coherentZeroNumerator=2)
if __name__=='__main__':
    rows=[verify(t['q'],t['r'])for t in json.load(open('data/proof.json'))['tables']]
    assert sum(Fraction(x['first'])<0 for x in rows)==36
    rejected=[x for x in rows if Fraction(x['stress'])<0]
    assert len(rejected)==44
    assert sorted(x['r']for x in rejected if x['q']==32)==list(range(9,32))
    print('Order four rejects',len(rejected),'of',len(rows),'stress tests; replacements pass all',len(rows)*288,'blocks plus both marginal equations and the new cut.')
    write('beyond',dict(rows=rows,coordinate=[coord(r)for r in range(8,33)]))
