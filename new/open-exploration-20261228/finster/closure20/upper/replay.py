"""Independent arithmetic using actual products, signed adjoints and the original character basis of Report 62."""
import sympy as s
import json, csv
from pathlib import Path
assert __debug__
R=s.Rational
M=s.Matrix
def lin(f,B,g):return (M([f])*B*M(g))[0]
def spectral(data,ledger):
    b=list(map(R,data["large"]));c=R(data["small"])
    assert b==[R(1,2000),R(7,25)] and c==R(1,10**12)
    X=[s.diag(1+u,1+c,-u,-c)for u in b]
    I=s.eye(4)
    T=[(s.trace((x-I/2)**2),-x[0,0]*x[2,2]+x[1,1]*x[3,3]) for x in X]
    table=[s.zeros(2) for i in range(11)]
    primal=json.loads(Path("primal.json").read_text());mu=R(primal['u'])
    assert 0<mu<R(4816,10000)
    rows=list(csv.DictReader(open(ledger)))
    assert len(rows)==len(data['cuts'])==8
    count=S=0
    for (i,j,w,a,b,d,u,v),row in zip(data['cuts'],rows):
        w,u,v=map(R,(w,u,v))
        assert w>0 and 0<=u<=1 and 0<=v<=1
        x=X[i];U=s.zeros(4)
        h,l=sorted({1,2,3}-{a});k,m=sorted(set(range(4))-{b,d})
        for r,p,z,q,t in [(0,a,b,d,u),(h,l,k,m,v)]:
            U[r,z]=U[p,q]=s.sqrt(1-t)
            U[r,q]=s.sqrt(t);U[p,z]=-s.sqrt(t)
        assert U.T*U==I
        y=U*X[j]*U.T
        p=x*y
        _,t,E,f,g=p.charpoly().all_coeffs()
        t,f=-t,-f
        a1,h=T[i];a2,l=T[j]
        def E0(z,r):return (z-I/2)**2-I*r/4
        def mark(z,r,d):
            A=z.det()*z.inv()
            return A-I*s.trace(A)/4-E0(z,r)/(5*d)
        rho=s.simplify(s.trace(E0(x,a1)*E0(y,a2)))
        extra=s.simplify(i*j*s.trace(mark(x,a1,h)*mark(y,a2,l)))
        S+=w*(1+(i!=j))*(i*s.trace(mark(x,a1,h)**2)+j*s.trace(mark(y,a2,l)**2))/2
        count+=w*(1+(i!=j))*extra
        # Triangular sum of squared absolute eigenvalues. For each two-root factor
        # use |disc| and the squared trace, then enclose the two square roots.
        el=eh=g2=0
        for C in [p.extract([0,a],[0,a]),p.extract(sorted({1,2,3}-{a}),sorted({1,2,3}-{a}))]:
            A,B=s.trace(C),C.det()
            gg=(A*A+abs(A*A-4*B))/2
            expr=gg+2*abs(B)
            L=s.floor(10**26*s.sqrt(expr))/10**26
            H=L+R(1,10**26)
            assert L**2<=expr<=H**2
            el+=L;eh+=H;g2+=gg
        assert el<=R(row['smin'])<=R(row['smax'])<=eh
        assert R(row['tr'])==t and R(row['e3'])==f and R(row['weight'])==w and R(row['sum_square'])==g2
        assert R(row['rho'])*h*l==rho and R(row['mixed'])==extra
        z=[(t**3+3*t*s.trace(p**2)+2*s.trace(p**3))/6,(t**3-s.trace(p**3))/3,f,(t**2+s.trace(p**2))/2,E,t-1,1]
        form=sum(q*R(b)for q,b in zip(z+[rho],primal['rows'][i+j]))+mu*extra
        assert g2-eh*eh/12-R(1,2)-form>R(1,10**9)
        for mat,val in zip(table,z+[g2-el**2/4-R(1,5),eh**2-R(9,5),rho,extra]):
            mat[i,j]+=w*val
            if i!=j:mat[j,i]+=w*val
    assert s.floor(1-S/count)==(30 if ledger=="actual.csv" else 34)
    return T,table
# The next columns are the untransformed entries in thirteen/forcedcheck.py,
# specialized at delta=0 and divided by the appropriate power of w.
def blocks(a):
    def adj(b,c,d,e):
        return [R(b,12)*a+(R(c)+R(b,3))/4,R(d,2),R(e)]
    plain=[(3*a+5)/2,(5-a)/2,(1-a)/2,(a+5)/2,(3-a)/2,0,1]
    return plain,[adj(9,18,7,1),adj(-3,2,-1,1),adj(6,8,0,0),adj(0,24,4,0),adj(3,10,7,1)]
def dual(data,file):
    T,table=spectral(data,file)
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
            Y[3*i+1,3*j+1]=table[9][i,j]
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
    mass=sum(G);loss=sum(table[10])
    assert mass>0 and V<0 and loss<0
    if file=="actual.csv":
        assert U+V/6<-mass*R(435,10**6)
        assert U+V*R(3311,20000)<-mass*R(11,10**6)
    else:assert U+V/6-loss*R(4814,10000)<-mass*R(1,10**9)
    print(file,'direct products, dual blocks, prices and separating mark passed')
    return T

def positive(data,T):
    # In the original basis derive the six positive primal blocks.
    levels=[s.zeros(2*w)for w in (1,3,2,1,1,1)]
    D=M([[428,-126,8],[-126,147,-84],[8,-84,176]])/1344
    for i,(a,f) in enumerate(T):
        for j,(b,g) in enumerate(T):
            A,B,C,H,E,F,G,Z=map(R,data['rows'][i+j])
            p,x=blocks(a);q,y=blocks(b)
            H0=sum(r*t*u/v for r,t,u,v in zip([A,B,C,H,E,F,G],p,q,[20,20,4,10,6,1,1]))
            H1=(A-B)*M(x[0])*M(y[0]).T/21 + B*M(x[2:]).T*D*M(y[2:])+C*M(x[1])*M(y[1]).T+H*M([3,1,0])*M([[3,1,0]])/6+E*M([1,-1,0])*M([[1,-1,0]])/2+s.diag(F,Z,0)
            H2=(A*M([2,1])*M([[2,1]])+B*M([1,-1])*M([[1,-1]]))/2+s.diag(H,0)
            for J,K in zip(levels,[M([H0]),H1,H2,M([E+3*B/2]),M([B]),M([A])]):
                w=K.rows
                J[w*i:w*(i+1),w*j:w*(j+1)]=K
    for x in levels:
        assert x==x.T and all(x[:i,:i].det()>0 for i in range(1,x.rows+1))
    print('six primal blocks positive in the original basis')
if __name__=='__main__':
    a,b=[json.loads(Path(n+'.json').read_text()) for n in ['dual','payment']]
    assert [z[:2]+z[3:]for z in a['cuts']]==[z[:2]+z[3:]for z in b['cuts']]
    T=dual(a,'actual.csv')
    dual(b,'required.csv')
    positive(json.loads(Path('primal.json').read_text()),T)
