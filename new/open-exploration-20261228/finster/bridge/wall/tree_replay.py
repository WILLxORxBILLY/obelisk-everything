"""Cross-check tree.py with actual matrices and polynomial sign conditions on opposite faces.
Uses SymPy and integer-enclosed roots. Does not call the primary reader.
"""
from replay import spectral, blocks, lin, R, M, s, Path, json
from tree import controls
from math import isqrt
from itertools import product
if not __debug__:raise SystemExit('enable assertions')
# Positive-level reconstruction in the second reader's source basis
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
    for X in [G,Y,Z,W,H,V]:
        assert X==X.T
        # Alternating characteristic coefficients certify positive spectrum.
        for j,c in enumerate(X.charpoly().all_coeffs()):assert (-1)**j*c>0
    U=sum(table[7]);V=sum(table[8])
    assert sum(G)>0 and V>0
    assert (U+V*R(7,172))/sum(G)<-R(363,10**4)
    assert (U+V*R(39,500))/sum(G)<-R(2,10**4)
    assert -U*10**10//V==782127918
    print(file,'six strict dual levels, normalized violations, root in (.0782127918,.0782127919)')

# Truncated square roots induce a uniform operator-norm error.
D=10**32
def rad(q):
    v=R(isqrt(int(q*D**2//1)),D)
    assert v*v<=q<(v+R(1,D))**2
    return v
def vals(typ):
    a,f=map(R,typ)
    assert 0<a-2*f<a+2*f<9 and a-2*f>1
    return [(1+i*rad(a+2*j*f))/2 for i in [1,-1] for j in [1,-1]]
def tc(group,c,S):
    i,j,_,ss,r,x,t,_,_=group
    a,f=map(R,S[i]);b,g=map(R,S[j])
    r,v,h=map(R,(r,x,ss))
    m,n=(a-1+2*f)/4,(a-1-2*f)/4
    p=r**2;q=m*n*((b-1)**2-4*g*g)/(16*p)
    if not c:
        assert i==j and (p,q,h,v)==(m*m,n*n,1+a,f)
        return R(1),R(1)
    y=s.Symbol('y')
    coeff=s.Poly((y*y-(h/2+v)*y+p)*(y*y-(h/2-v)*y+q),y).all_coeffs()
    target=M(coeff[1:4]);assert coeff[4]==p*q and R(t)==h
    p,E,*centers=c
    p=list(map(int,p))
    edges=[tuple(map(int,e)) for e in E.split()]
    assert sorted(p)==list(range(4))
    # Binary edge incidence has trivial kernel.
    for bits in product(range(2),repeat=3):
        incidence=0
        for bit,(r,u) in zip(bits,edges):
            assert 0<=r<u<4
            if bit:incidence^=2**r+2**u
        assert bool(incidence)==any(bits)
    P=s.eye(4)[p,:]
    X=s.diag(*vals(S[i]));Y=s.diag(*vals(S[j]))
    A=s.diag(1,-1,1,-1)
    corners={};lo=[];hi=[]
    for bits in product([-1,1],repeat=3):
        U=P
        for v,k,(r,u) in zip(centers,bits,edges):
            sine2=R(v+100*k,10**10);assert 0<sine2<1
            G=s.eye(4)
            G[r,r]=G[u,u]=rad(1-sine2)
            G[u,r]=rad(sine2);G[r,u]=-G[u,r]
            U=G*U
        corners[bits]=M((X*U*Y*U.T).charpoly().all_coeffs()[1:4])-target
        Rhat=(A*U*A*U.T).trace()/4
        lo.append(Rhat-R(10**7,D));hi.append(Rhat+R(10**7,D))
    # Secants from the all-minus corner, no point Jacobian needed.
    J=M.hstack(*[corners[tuple(1 if a==h else -1 for a in range(3))]-corners[-1,-1,-1] for h in range(3)])
    B=J.inv()
    for bits,res in corners.items():
        for bit,y,row in zip(bits,B*res,B.tolist()):
            assert bit*y>R(1,3)+sum(map(abs,row))*R(10**7,D)
    return min(lo),max(hi)

data=json.loads(Path('actual.json').read_text())
dual(data,'actual')
acc={};num=0
for group,control in zip(data['cuts'],controls,strict=True):
    idx=tuple(group[:2]);w=R(group[2])
    bins=[tc(group,c,data['types']) for c in control or [None]]
    num+=len(control)
    lo,hi=acc.get(idx,(0,0))
    acc[idx]=lo+w*bins[0][1],hi+w*bins[-1][0]
assert num==9 and set(acc)=={(0,0),(0,1),(1,1)}
for (i,j),(lo,hi) in acc.items():
    scale=R(data['types'][i][1])*R(data['types'][j][1])
    y=R(data['Y15'][3*i+1][3*j+1])
    assert lo*scale+R(1,5000)<y<hi*scale-R(1,5000)
print('72 direct matrix corners, 216 face signs, exact diagonal and three aggregate R brackets verified')
