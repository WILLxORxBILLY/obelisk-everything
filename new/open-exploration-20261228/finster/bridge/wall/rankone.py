"""The same ten matrix pairs with exact iid spectral types. Run from this directory."""
from tree_replay import tc,controls,spectral,blocks,lin,R,M,s,Path,json
from tree import verify,Q
if not __debug__:raise SystemExit('enable assertions')
def dual(data,file):
    T,table=spectral(data)
    N=len(T)
    raw=lambda key:M([[R(x) for x in row] for row in data[key]])
    Y=raw("Y15"); Z=raw("Y84")
    G=table[6]
    H,V,W=s.zeros(N),s.zeros(N),s.zeros(N)
    gram=M([[428,-126,8],[-126,147,-84],[8,-84,176]])/1344
    for i,(a,f) in enumerate(T):
        for j,(b,g) in enumerate(T):
            p,x=blocks(a);q,y=blocks(b)
            residual=M([A[i,j] for A in table[:7]])-M([G[i,j]*u*v/d for u,v,d in zip(p,q,[20,20,4,10,6,1,1])])
            assert residual[6]==0
            # Switch back from the e3-adjoint coordinate to E3.
            ii=slice(3*i,3*i+3);jj=slice(3*j,3*j+3)
            assert abs(Y[3*i+1,3*j+1])<=f*g*G[i,j]
            Y[3*i,3*j]=residual[5]
            Y[3*i+2,3*j+2]=residual[2]
            def C(z):return M([[1,0,0],[0,1,0],z[1]])
            U=C(x).inv()*Y[ii,jj]*C(y).inv().T
            mat=M(x)*U*M(y).T
            J=sum(a*b for a,b in zip(mat[2:,2:],gram))
            residual-=M([mat[0,0]/21,J-mat[0,0]/21,mat[1,1],
                         lin([3,1,0],U,[3,1,0])/6,lin([1,-1,0],U,[1,-1,0])/2,U[0,0],0])
            Z[2*i,2*j]=residual[3]
            R84=Z[2*i:2*i+2,2*j:2*j+2]
            residual-=M([lin([2,1],R84,[2,1])/2,lin([1,-1],R84,[1,-1])/2,0,R84[0,0],0,0,0])
            W[i,j]=residual[4]
            residual-=M([0,3*W[i,j]/2,0,0,W[i,j],0,0])
            H[i,j],V[i,j]=residual[:2]
            assert list(residual[2:])==[0]*5
    pi=M([2,1])/3
    assert G==pi*pi.T
    for X in [Y,Z,W,H,V]:
        assert X==X.T
        # Alternating characteristic coefficients certify positive spectrum.
        for j,c in enumerate(X.charpoly().all_coeffs()):assert (-1)**j*c>0
    U=sum(table[7]);V=sum(table[8])
    assert V>0 and U+V*R(7,172)<-R(364,10000) and U+V*R(77,1000)<-R(3,10000)
    print(file,'spectral types iid with masses (2/3,1/3), five strict higher levels.')
    print('price test root in units of 10^-10:',-U*10**10//V, -U*10**10//V+1)
    same=[r for r in data['cuts'] if r[:2]==[1,1]]
    assert len(same)==1 and R(same[0][2])==R(1,9)
    c=R(same[0][6])-1
    a=T[1][0]
    assert a/15<c<a and (a-c)**2/14>R(2,7)
    print('type 1, trace-two centered conditional mean',c,'radius squared',a,'iid variance bound',(a-c)**2/14)
    print('negativity exceeds 364/10000 at 7/172 and 3/10000 at 77/1000')
data=json.loads(Path('rankone.json').read_text())
ref=json.loads(Path('actual.json').read_text())
assert data['types']==ref['types']
assert all(a[:2]+a[3:]==b[:2]+b[3:] for a,b in zip(data['cuts'],ref['cuts'],strict=True))
dual(data,'rankone')
for method in (1,2):
    acc={}
    for group,choices in zip(data['cuts'],controls,strict=True):
        idx=tuple(group[:2]);w=R(group[2]);lo,hi=acc.get(idx,(0,0))
        if method==1:
            v=[verify(group,c,data) for c in choices or [None]]
            low,high=v[0].hi,v[-1].lo
        else:
            v=[tc(group,c,data['types']) for c in choices or [None]]
            low,high=v[0][1],v[-1][0]
        acc[idx]=lo+w*low,hi+w*high
    assert set(acc)=={(0,0),(0,1),(1,1)}
    for (i,j),(lo,hi) in acc.items():
        scale=R(data['types'][i][1])*R(data['types'][j][1])
        y=R(data['Y15'][3*i+1][3*j+1])
        assert lo*scale+R(1,5000)<y<hi*scale-R(1,5000)
    print('reader',method,'all three signed inner products matched with strict brackets')
