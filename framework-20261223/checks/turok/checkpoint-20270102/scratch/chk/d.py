import numpy as np, sympy as sp, itertools
# antilinear mirror map J(phi)=n.sigma eps phi^* ; J^2 = M M^*
s=[np.eye(2),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1])]
eps=np.array([[0,1],[-1,0]])
for nm,M in (('timelike n (bang)',s[0]@eps),('spacelike n (z wall)',s[3]@eps),('spacelike n (x wall)',s[1]@eps),('spacelike n (y wall)',s[2]@eps)):
    J2=(M@M.conj()); com=[nm2 for nm2,U in zip('XYZ',s[1:]) if np.allclose(M@(1j*U).conj(),(1j*U)@M)]
    print(nm,'J^2=',J2[0,0].real,'commutes with rotations about',com)
def grp(gs):
    S=[np.eye(2,dtype=complex)]
    ch=True
    while ch:
        ch=False
        for a in list(S):
            for g in gs:
                m=a@g
                if not any(np.allclose(m,q) for q in S): S.append(m);ch=True
    return S
D=grp([s[1].astype(complex),s[3].astype(complex)]);Q=grp([1j*s[1],1j*s[3]])
for n,G in (('real lifts D4',D),('i-lifts Q8',Q)):
    print(n,len(G),'square to -I:',sum(np.allclose(g@g,-np.eye(2)) for g in G),'Frobenius-Schur indicator',round(sum(np.trace(g@g) for g in G).real/len(G),6))
# four distinctions vs four epochs
ep={'bang':(0,1),'dS':(1,0),'eq+':(1,1),'eq-':(1,-1)}
pr=lambda v:next(k for k,w in ep.items() if v[0]*w[1]-v[1]*w[0]==0)
mir={k:pr((-v[0],v[1])) for k,v in ep.items()};dua={k:pr((v[1],v[0])) for k,v in ep.items()}
print('mirror',mir);print('duality',dua)
isS,no,bo,ne=(1,0),(0,1),(1,1),(0,0);d1=lambda p:(p[1],p[0]);d2=lambda p:(1-p[1],1-p[0])
L={'bang':isS,'dS':no,'eq+':bo,'eq-':ne}
print('duality=d1:',all(L[dua[k]]==d1(L[k]) for k in L),' mirror=d2:',all(L[mir[k]]==d2(L[k]) for k in L))
# occupation: n=sin^2(lam/2)
x=sp.symbols('x',real=True);n=sp.sin(x/2)**2
print('4n(1-n)=sin^2',sp.simplify(4*n*(1-n)-sp.sin(x)**2)==0,' m=1-2n=cos',sp.simplify(1-2*n-sp.cos(x))==0)
# radiation / vacuum share
a,r,l=sp.symbols('a r l',positive=True);p=l/(r/a**4+l)
print('log-odds = 4 ln(a/a0):',sp.simplify(sp.expand_log(sp.log(sp.simplify(p/(1-p))),force=True)-4*sp.log(a)+sp.log(r)-sp.log(l))==0)
# boost by i pi
e=sp.I*sp.pi; print('boost(i pi)=',sp.Matrix([[sp.cosh(e),sp.sinh(e)],[sp.sinh(e),sp.cosh(e)]]).tolist())
print('ns pulls: ACT+ %.1f, Planck18 %.1f'%((.974-.958)/.003,(.9649-.958)/.0042))
