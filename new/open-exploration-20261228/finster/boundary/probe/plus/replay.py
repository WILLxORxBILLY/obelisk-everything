"""Independent exact replay. Realified Pauli contractions, directional sums and characteristic signs."""
from flint import fmpz_mat as Mat
from itertools import product,combinations_with_replacement
from fractions import Fraction as Q
from math import gcd,prod
import csv,json
if not __debug__:raise SystemExit('assertions required')

def kron(a,b):
    return [[s*t for s in r for t in q] for r in a for q in b]
X=[[0,1],[1,0]]
Y=[[0,-1],[1,0]]
Z=[[1,0],[0,-1]]
I=[[1,0],[0,1]]
G=[Mat(kron(r,kron(a,b))) for r,a,b in [(I,X,I),(Y,Y,I),(I,Z,X),(Y,Z,Y),(I,Z,Z)]]
one=Mat(kron(I,kron(I,I)))
imag=Mat(kron(Y,kron(I,I)))
assert prod(G)==-one
W=[imag*G[i]*G[j] for i in range(5) for j in range(i+1,5)]
base=[one,*G,*W]
gram=lambda M,N:sum(int(M[i,j])*int(N[j,i]) for i in range(8) for j in range(8))
assert all(gram(M,N)==8*int(i==j) for i,M in enumerate(base) for j,N in enumerate(base))
def extract(e,r):
    # P = I + T/sqrt(2), Y = tI+sqrt(2) w.G + Z
    T=sum((u*g for u,g in zip(e,G)),0*one)
    assert T*T==int(2+2*r)*one and gram(T,one)==0
    attr=base
    C=[T*M for M in attr]
    vals=[[0]*10 for i in range(10)]
    mat=[[0]*10 for i in range(10)]
    for i,j in combinations_with_replacement(range(16),2):
        # Coefficients of 16 tau(P A_i P A_j) in basis 1,c=1/sqrt(2)
        a=2*gram(attr[i],attr[j])+gram(C[i],C[j])
        b=2*(gram(C[i],attr[j])+gram(attr[i],C[j]))
        for k in [i,j]:
            if 1<=k<=5:a,b=b,2*a
        if j<6:
            assert b==0 and a==32*((1,*e)[i])*((1,*e)[j])+16*r*int(i==j)*(1 if i==0 else -2)
        elif i<6:assert a==b==0
        else:
            vals[i-6][j-6]=vals[j-6][i-6]=a+int(16*r)*int(i==j)
            mat[i-6][j-6]=mat[j-6][i-6]=b
    return Mat(vals),Mat(mat)

def replay(d,mixed=False):
    E=[p for p in product([1,-1],repeat=5) if p.count(1)%2] if d else [tuple(2*s*int(j==i) for j in range(5)) for i in range(5) for s in (1,-1)]
    r=Q(3,2) if d else Q(1)
    poles=[extract(e,r) for e in E]
    base=('d' if d else 'w')+'mix'
    roots=json.load(open(base+'.json' if mixed else ('cones.json' if d else 'word.json')))
    assert len(roots)==(3 if d else 2) and 2*70711**2>100000**2
    rows=list(csv.DictReader(open(base+'.csv' if mixed else ('ledger.csv' if d else 'word.csv'))))
    assert len(rows)==len(set((u['root'],u['path']) for u in rows))
    s=0; seen=set();vol=[0]*len(roots)
    for index,row in enumerate(rows,1):
        root=int(row['root']);k=row['path'];assert index==int(row['leaf']) and root in range(len(roots))
        assert all((root,k[:i]) not in seen for i in range(len(k)))
        seen.add((root,k));vol[root]+=Q(1,2**len(k))
        u=[(1,0,0,0,0,0)]+[(0,)+(1,)*n+(0,)*(5-n) for n in range(1,6)]
        if root==2:u[5]=(0,1,1,1,1,-1)
        else:u[(5 if d else 1)*root]=(2,1,1,1,1,1) if d else (1,1,0,0,0,0)
        node=roots[root]
        for bit in k:
            i,j,p,l,h=node
            assert bit in '01' and 0<=i<j<6
            v=[Q(x)*Q(2)**p+Q(y) for x,y in zip(u[i],u[j])]
            v=[int(max(1,2**(-p))*x) for x in v]
            u[[i,j][int(bit)]]=tuple(x//gcd(*v) for x in v)
            node=[l,h][int(bit)]
        eta,L=node
        N=len(E)*10**8
        assert len(L)==len(E)
        U=0*poles[0][0];V=U;M=0;J=0;A=[]
        for (j,h,l,m,t),(a,b) in zip(L,poles):
            assert min(j,h,l,m,t)>=0 and j+h+l+m+t==10**8
            A.append(42*h+300*l+192*m+128*t)
            U=U+(300*l+192*m)*a;V=V+(300*l+192*m)*b
            M-=r*(258*l+96*m);J+=r*(42*j-54*m-86*t)
        C=min(M,M+J)
        drop=Q(1,200)
        if mixed:
            eta,dr=eta
            assert dr>=0
            drop=Q(dr,300*N)
        if eta is not None:C=min(eta,C)
        assert C==int(C)
        def val(z):
            t,*w=z
            total=Q(sum(a*(t+sum(x*y for x,y in zip(w,e)))**2 for a,e in zip(A,E))+C*(2*sum(x*x for x in w)-t*t),300*N)
            if mixed:return total+(Q(399,400)*(Q(2*(M-C),300*N)+drop)-Q(102 if d else 115,100))*t*t
            return total-Q(47,50)*t*t-Q(1,400)*sum((2*x-t*y)**2 for x,y in zip(w,E[0]))
        D=[val(v) for v in u]
        assert D.count(0)==int(row['zeros'])
        for v,f in zip(u,D):
            assert (f==0)==(not mixed and all(2*q==v[0]*z for q,z in zip(v[1:],E[0])))
        sl=[]
        for i,j in combinations_with_replacement(range(6),2):
            z=val([x+y for x,y in zip(u[i],u[j])])-D[i]-D[j]
            if i!=j or D[i]:sl.append(z/(2*max(map(abs,u[i]))*max(map(abs,u[j]))))
        assert min(sl)==Q(row['polar'])>0
        reserve=Q(row['matrix']);assert reserve>0
        # B=P-quadratic residual divided by 2, hence scale 32.
        h=32*100000*(C-300*N*(drop+reserve))
        assert h==int(h)
        for sig in [1,-1]:
            T=100000*U+(sig*70711)*V+Mat([[int(h)*int(i==j) for j in range(10)] for i in range(10)])
            assert T==T.transpose() and len((-T).charpoly().coeffs())==11 and min((-T).charpoly().coeffs())>0
            s+=1
    assert vol==[1]*len(roots)
    print('PASS','D' if d else 'W','small-cap' if mixed else 'unrestricted',len(rows),'cones, realified Pauli polars,',s,'positive characteristic polynomials and exact prefix coverage')
replay(True,True)
replay(False,True)

with open('radial.csv') as f:
    rows=list(csv.DictReader(f))
assert len(rows)==401
for i,row in enumerate(rows):
    r,b,Q1,Q2,gap=map(Q,row.values())
    assert r==Q(i,100) and b==r*r+1
    g=2*b/5
    hull=max(0,(1+1/r)*(g-(r-1)**2)/2) if r>=1 else 1-r*r+g
    assert Q1==Q(7,50)*r*r+hull
    assert 50*Q2==47+8*abs(r-1) and 0<=gap==Q1-Q2
print('PASS independent angular replay, radial.csv')
