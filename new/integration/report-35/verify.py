"""Exact replay of all rank obstructions and degree-six positive functionals."""
from diagrams import *
from bridge import write
from math import comb
from pathlib import Path
import json

def load(name):return json.loads(Path('certificates',name+'.json').read_text(),parse_int=int)
def excluded(q,r,s):
    terms=load('cuts'+s)
    dual=load('dual'+s)
    W=dual['weights']
    D=dual['den']
    assert min(W)>0 and D>0 and len(W)==len(terms)==21
    A=np.stack([cut(q,r,k,v)for k,v in terms])
    C=sum(w*R[i].astype(object) for i,w in dual['repair'])
    total=np.asarray(W,dtype=object)@A+C
    assert total[unit]==-D and np.count_nonzero(total)==1
    assert all(a.any() for a in A)
    print('Excluded',q,r,'squares',len(W),'denominator digits',len(str(D)),'residual coordinates',np.count_nonzero(total))
    return dict(q=q,r=r,terms=[dict(kind=k,n=len(v),weight=str(w),form=v)for (k,v),w in zip(terms,W)],
        denominator=str(D),residual=[str(x)for x in total])

def positive(q,r):
    z=np.array(load(f'fix-{q}-{r}'),dtype=object)
    assert z.shape==(112,)and all(type(x)is int for x in z)and z[unit]>0
    assert not (equations(r).astype(object)@z).any()
    T=U[1]
    assert r*z[idx[I,I,T,I]]==z[unit]
    if q*r==256:
        for a,b,e,u in whole:
            for i,j in a:
                if j<3 or i>=3 or (i,j)not in b:continue
                s,x=con(e,i,j);t,y=con(u,i,j)
                assert z[idx[a,b,e,u]]*r**(1-s)*q**(1-t)==z[idx[a,b,x,y]]
    if q==r:
        assert all(z[idx[a,b,e,u]]==z[idx[a,b,u,e]]for a,b,e,u in whole)
    ranks={}
    for name,L in blocks(q,r,z):
        j=psd(L)
        assert j>=0,(q,r,name,j)
        ranks[name]=j
    assert len(ranks)==288
    # Deliberately break the table at normalization and also corrupt one free entry.
    zz=z.copy();zz[unit]*=-1
    assert any(psd(L)<0 for _,L in blocks(q,r,zz))
    zz=z.copy();zz[idx[I,I,I,T]]+=10*z[unit]
    assert any(psd(L)<0 for _,L in blocks(q,r,zz))
    return dict(q=q,r=r,normalization=str(z[unit]),m2=str(z[idx[I,I,I,T]]),ranks=ranks)
def tail(q,r):
    # Independent expansion of the parent exterior criterion.
    k=q-r
    s=[comb(q,j)for j in range(q+1)]
    for i in range(r):
        for j in range(1,q+1):s[j]+=s[j-1]
    return all(e%256==0 for e in s[k+1:])
def row(q,r):
    res=[comb(q,a)*2**(q-a)%256 for a in range(min(r,q+1))]
    assert tail(q,r)==(not any(res)) if q>=r else True
    return dict(q=q,r=r,volume=q*r,box=q>=r and q*r>=256,ext=q>=r and not any(res),
                residue=res,six=(q>=20 or (q==19 and r>=15)) if q>=r and q*r>=256 else False)
if __name__=='__main__':
    neg=[excluded(18,18,'18'),excluded(19,14,'')]
    tables=[];grid=[];need={(19,15)}
    for r in range(8,33):
        line=[row(q,r) for q in range(16,37)]
        low=next(t['q']for t in line if t['box']and t['ext']and t['six'])
        need.update([(low,r),(32,r)])
        grid.append(dict(r=r,low=low,line=line))
    assert len(need)==46
    assert min(t['low'] for t in grid)==20
    for q,r in sorted(need):tables.append(positive(q,r))
    print('Exact tables',len(tables),'PSD blocks',sum(len(t['ranks'])for t in tables),'corruptions rejected',2*len(tables))
    print('Combined test, retained 8 through 32', [v['low'] for v in grid])
    write('proof',dict(tables=tables,dual=neg,grid=grid))
