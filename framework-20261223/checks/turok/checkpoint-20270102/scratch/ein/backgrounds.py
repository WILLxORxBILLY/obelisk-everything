"""Seven worlds for the conformally flat gravity potential V = 1/2 p^2 (q - b p/2)^2, p=metric field, q=partner.
Background (p0,q0): the linear terms are dropped, because the background solves the equation of motion.
Family: everything built from H0 and V. Safe = no negative probability on the whole span of words."""
import os; os.environ['OPENBLAS_NUM_THREADS']='2'
import numpy as np, sympy as sp, itertools
from one_way import gram
def parts(p0,q0,b):
    p,q=sp.symbols('p q'); V=sp.expand(sp.Rational(1,2)*(p0+p)**2*((q0+q)-sp.nsimplify(b)*(p0+p)/2)**2)
    return {m:float(c) for m,c in sp.Poly(V,p,q).terms() if sum(m)>1}
def model(N,p0,q0,b):
    M=N+4; idx=[(i,j) for i in range(M+1) for j in range(M+1-i)]; pos={s:k for k,s in enumerate(idx)}; D=len(idx)
    a=np.zeros((D,D)); c=np.zeros((D,D))
    for (i,j),k in pos.items():
        if i: a[pos[i-1,j],k]=np.sqrt(i)
        if j: c[pos[i,j-1],k]=np.sqrt(j)
    G=np.diag([(-1.)**j for i,j in idx]); dag=lambda X:G@X.T@G
    w=(a+dag(a))/np.sqrt(2); x=(c+dag(c))/np.sqrt(2); P=(w-x)/np.sqrt(2); Q=(w+x)/np.sqrt(2)
    pw=np.linalg.matrix_power; V=sum(k*(pw(P,i)@pw(Q,j)+pw(Q,j)@pw(P,i))/2 for (i,j),k in parts(p0,q0,b).items())
    keep=[k for k,s in enumerate(idx) if sum(s)<=N]; r=np.ix_(keep,keep)
    ch=[sum(1 for (i,j) in parts(p0,q0,b) if (i>j)-(i<j)==z) for z in (1,-1)]
    return G[r],np.diag([float(sum(idx[k])+1) for k in keep]),V[r],ch
W=[('empty',0,0,1),('flat',1,0,0),('flat_up',1,sp.Rational(1,2),1),('flat_down',1,-sp.Rational(1,2),-1),('de_sitter',1,1,0),('de_sitter_2',1,sp.Rational(1,3),0),('anti_de_sitter',1,-1,0),('de_sitter_plus',1,1,sp.Rational(1,2)),('de_sitter_minus',1,1,-sp.Rational(1,2))]
print('world             pushes up/down   lowest probability on unit processes (N=2,3,4)   safe')
for n,p0,q0,b in W:
    e=[]
    for N,L in ((2,8),(3,6),(4,5)):
        G,H,V,ch=model(N,p0,q0,b); e.append(gram(G,H,V,L)[0][0])
    print('%-17s  %d / %d            %+.1e  %+.1e  %+.1e      %s'%(n,*[int(c>0) for c in ch],*e,'yes' if min(e)>-1e-7 else 'NO'))
# the Einstein term that curvature makes by itself
B,ph,d,r=sp.symbols('B phi dphi2 rho')       # B = box phi ; up to a total derivative phi*box(phi) = -(d phi)^2
y=B/ph-r*ph**2
print('curvature identity:',sp.simplify(-(B/ph)**2/2-(-y**2/2-r*ph*B+r**2*ph**4/2))==0,'-> Einstein term b = 2 rho, cosmological term rho^2/2')
t,H=sp.symbols('t H',positive=True); f=1/(H*t); print('de Sitter: box(phi)/phi^3 =',sp.simplify(sp.diff(f,t,2)/f**3))
# size: (b/2)/lam^2 = 3 M^2 in magnitude, b = 2 rho = 4 H^2
H0,Mp=1.44e-33,2.435e27; print('coupling needed for the observed values of H and M: lam^2 = 2H^2/(3M^2) = %.1e'%(2*H0**2/3/Mp**2))
m,s,tt=1.,10.,-3.; print('ghost+normal -> ghost+ghost at s=10m^2, t=-3m^2: M/lam^2 = %.3f'%(-6*(4*m**6-3*m**4*s-3*m**4*tt+m**2*s**2-2*m**2*s*tt+m**2*tt**2+s**2*tt+s*tt**2)/((s-m**2)*(tt-m**2)*(s+tt-2*m**2))))
