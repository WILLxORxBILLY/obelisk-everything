"""Independent dual reconstruction using rational Schur characters.
The slices are evaluated at both signed poles, then interpolated.
No data or code are loaded from the primal solver or first reader.
"""
import sympy as s
from pathlib import Path
import json
if not __debug__: raise SystemExit("enable assertions")
R=s.Rational
M=s.Matrix
def lin(f,B,g):return (M([f])*B*M(g))[0]
def decode(a,f):
    u=(a-1+2*f)/4
    v=(a-1-2*f)/4
    assert u>v>0
    return u,v
def spectral(data):
    T=[list(map(R,v)) for v in data['types']]
    N=len(T)
    m=[decode(*v) for v in T]
    table=[s.zeros(N,N) for _ in range(9)]
    for i,j,*terms in data['cuts']:
        wt,S,r,x,t,k,l=map(R,terms)
        assert i in range(N) and j in range(i,N) and wt>0 and k in [0,1] and l in [-1,1]
        a,f=T[i];b,g=T[j]
        P=m[i][0]*m[j][0];Q=m[i][1]*m[j][1]
        p=r**2;q=P*Q/p;A=S/2+x;B=S-A
        assert A>=0 and B>=0 and r>0 and P>=p>=q>0
        assert A**2>=4*p and B**2>=4*q and S**2<=(1+a)*(1+b)
        assert -S<=t<=S and (t-1)**2<=a*b
        # Direct polynomial of the four sizes, admissibility of both trace limits.
        y=s.Symbol("y")
        _,_,E2,U3,_=s.Poly((y*y-A*y+p)*(y*y-B*y+q),y).all_coeffs()
        E3=-U3
        L=(1+4*m[i][1])*(1+4*m[j][1])*P**2
        H=(1+4*m[i][0])*(1+4*m[j][0])*Q**2
        for sign in [1,-1]:
            target=2*(E3-p*(S-sign*t))-sign*(P+Q)
            assert target<=0 or target**2<=L+H or (target**2-L-H)**2<=4*L*H
        pa=lambda z:M([z**3-2*z*E2+s.sign(z)*E3,z*E2-s.sign(z)*E3,
                      s.sign(z)*E3,z**2-E2,E2,z-1,1])
        row=((S+t)*pa(S)+(S-t)*pa(-S))/(2*S)
        if not k:
            penalty=M([t,0,0,1,0,0,0])
        else:
            v=l*(p-q)/S
            penalty=M([-v,t+v,-v,1,1,0,0])/2
        row-=(S*S-t*t)*penalty
        for mat,value in zip(table,list(row)+[R(3,4)*S**2-2*E2-R(1,5),S**2-R(9,5)]):
            mat[i,j]+=wt*value
            if i!=j:mat[j,i]+=wt*value
    return T,table

# The next columns are the untransformed entries in thirteen/forcedcheck.py,
# specialized at delta=0 and divided by the appropriate power of w.
def blocks(a):
    def adj(b,c,d,e):
        return [R(b,12)*a+(R(c)+R(b,3))/4,R(d,2),R(e)]
    plain=[(3*a+5)/2,(5-a)/2,(1-a)/2,(a+5)/2,(3-a)/2,0,1]
    return plain,[adj(9,18,7,1),adj(-3,2,-1,1),adj(6,8,0,0),adj(0,24,4,0),adj(3,10,7,1)]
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
    assert 0<sum(G)<=1
    gap=lambda q:(U+V*q)/sum(G)
    if file=="low":
        assert gap(R(79,1000))<-R(19,100000) and V>0
        assert gap(R(7,172))<-R(91,2500)
    else:
        assert gap(R(323,2000))<-R(9,10**8) and V<0
        assert gap(R(1,6))<-R(17,10000)
    print(file,"positive spectra for all six dual levels and affine violation")
    root=-U/V
    print("root multiplied by 10^10 enclosed by",int(root*10**10),int(root*10**10)+1)
for name in ("low","high"):
    dual(json.loads(Path(name+".json").read_text()),name)
