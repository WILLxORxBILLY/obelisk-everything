"""Construct the loading isometries, endpoint allocations and check the operational dual."""
import itertools,json,sys
from pathlib import Path
import numpy as np
from streams import save,protocol
sys.path.insert(0,str(Path('../report-13').resolve()))
from fancontact import *
def high(pairs):
    # Each five-edge component is a pair of degree-three hubs.
    pieces=[[(0,1),(0,2),(0,3),(1,4),(1,5)]]*(2 if n==14 else 3)
    if n==14:pieces=pieces+[[(0,1),(0,2),(0,3)]]
    pieces=pieces+[[(0,1)]]
    es=[(6*i+s,6*i+t) for i,piece in enumerate(pieces) for s,t in piece]
    def back(ids,order):
        if not ids:return order
        i=ids[0]
        for j,e in enumerate(es):
            if j in order:continue
            if all(not set(e)&set(es[k]) for r,k in enumerate(order) if pairs[perm[r]][1]==pairs[i][1]):
                sol=back(ids[1:],order+[j])
                if sol:return sol
    perm=sorted(range(n),key=lambda i:pairs[i][1])
    js=back(perm,[])
    assert sorted(js)==list(range(n))
    mapping=[es[js[perm.index(i)]] for i in range(n)]
    return mapping
def check():
    m=n-10
    A,J,H,pairs=protocol(m)
    path=Path('../report-13/certificates/'+kind+'-matrix.json')
    src=json.loads(path.read_text())
    assert list(map(tuple,src['edges']))==edges
    hi=high(pairs)
    for E in [hi,edges]:
        for i,j in itertools.combinations(range(n),2):
            if pairs[i][1]==pairs[j][1]:assert set(E[i]).isdisjoint(E[j])
    labels=json.loads(Path('certificates/stream'+str(m)+'.json').read_text())
    game=json.loads(Path('certificates/game'+str(n)+'.json').read_text())
    def center(z):return (int(z[0])+int(z[1]))/(2*10**z[2])
    weights=list(map(center,game['prior']))
    K=np.array(src['K'])
    d=a+b
    O=np.block([[np.zeros((a,a)),K],[K.T,np.zeros((b,b))]])
    psi=np.array([case['psi'] for case in src['cases']])
    I=np.eye(d); gates={}
    for i,x in enumerate(A):
        U=I.copy();U[[0,i]]=U[[i,0]];gates[x]=U
    for y in J:
        ids=[i for i,p in enumerate(pairs) if p[1]==y]
        pos=[A.index(pairs[i][0]) for i in ids]
        U=np.empty((d,d));U[:,pos]=psi[ids].T
        U[:,sorted(set(range(d))-set(pos))]=np.linalg.qr(psi[ids].T,mode='complete')[0][:,len(pos):]
        assert np.linalg.norm(U.T@U-I)<2e-12
        gates[y]=U
    gates.update({x:I for x in H})
    cols=[np.array([(-1)**((z&v).bit_count()%2) for z in src['masks']]) for v in labels['columns']]
    avg=np.zeros_like(I);diff=avg.copy()
    for i,w in enumerate(labels['words']):
        x=I[:,0]
        for u in w:x=gates[u]@x
        assert np.linalg.norm(x-psi[i])<1e-12
        for bit in [0,1]:
            if bit:
                for j in labels['singleton'][i]:x=cols[j]*x
            assert abs(x@O@x-(-1)**bit*center(game['beta']))<2e-12
            term=weights[i]*np.outer(x,x)/2
            avg+=term;diff+=(-1)**bit*term
    vals,V=np.linalg.eigh(avg)
    assert min(vals)>1e-6
    SLD=V@(2*(V.T@diff@V)/(vals[:,None]+vals[None,:]))@V.T
    assert abs(1-np.trace(SLD@diff)-center(game['b0']))<2e-12
    assert abs(abs(np.linalg.eigvalsh(diff)).sum()-center(game['beta']))<2e-12
    save('load'+str(n),dict(contact=edges,high=hi,first=A,
         second={k:[[A.index(x),i] for i,(x,y) in enumerate(pairs) if k==y] for k in J}))
    print(n,'two exact matching tests. Numerical stream, signed trace norm and full Sylvester check below 2e-12')
if __name__=='__main__':check()
