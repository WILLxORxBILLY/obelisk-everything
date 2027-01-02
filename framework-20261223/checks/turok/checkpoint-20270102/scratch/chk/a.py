import sympy as sp, mpmath as mp, itertools
# 1. Friedmann (radiation + Lambda + curvature), Boyle-Turok 2109.06204 eq 3
a,r,l,k,adot=sp.symbols('a r lambda kappa adot',positive=True)
F=lambda x:(r-3*k*x**2+l*x**4)/3
s=sp.sqrt(r/l)
print('mirror a->-a :',sp.simplify(F(-a)-F(a))==0)
b=s/a; bd=-s/a**2   # db/da
print('duality a->sqrt(r/l)/a :',sp.simplify(F(b)-F(a)*bd**2)==0)
b=-s/a
print('both    a->-sqrt(r/l)/a:',sp.simplify(F(b)-F(a)*bd**2)==0)
mu=sp.symbols('mu'); G=lambda x:F(x)+mu*x/3
print('with matter, mirror survives:',sp.simplify(G(-a)-G(a))==0,' duality survives:',sp.simplify(G(s/a)-G(a)*bd**2)==0)
Z=sp.Matrix([[1,0],[0,-1]]);X=sp.Matrix([[0,1],[1,0]])
print('XZ=-ZX',X*Z==-Z*X)
# numerics: shifts by half periods of a(eta)=alpha sn(beta eta,m), near-flat kappa
r_,l_,k_=mp.mpf(1),mp.mpf(1),mp.mpf('0.2')
c=(3*k_)**2/(l_*r_)   # (1+m)^2/m = c
ms=mp.polyroots([1,2-c,1]); m=[z for z in ms if mp.im(z)>0][0]
al=mp.sqrt(r_*(1+m)/(3*k_)); be=mp.sqrt(k_/(1+m))
A=lambda e: al*mp.ellipfun('sn',be*e,m=m)
if mp.re(A(mp.mpf('0.1')))<0: print('sign flip')
K=mp.ellipk(m);Kp=mp.ellipk(1-m)
e=mp.mpf('0.7'); a0=mp.sqrt(mp.sqrt(r_/l_))
print('a(e)=',mp.nstr(A(e),8),' ODE residual',mp.nstr(mp.diff(A,e)**2-(r_-3*k_*A(e)**2+l_*A(e)**4)/3,3))
for n,sh in (('2K',2*K/be),("iK'",1j*Kp/be),("2K+iK'",(2*K+1j*Kp)/be),("2K-iK'",(2*K-1j*Kp)/be)):
    v=A(e+sh); print(n,'shift=',mp.nstr(sh,8),' a(e+s)/a(e)=',mp.nstr(v/A(e),8),' a(e+s)*a(e)/a0^2=',mp.nstr(v*A(e)/a0**2,8))
# with matter: Klein four of Moebius maps permuting the 4 roots in pairs; lifts pairwise anticommute
R=mp.polyroots([1,0,-3*k_,mp.mpf('0.5'),r_],maxsteps=200,extraprec=200)
def mob(p,q,u,v): # involution swapping p<->q,u<->v : c a b + d(a+b)+e=0
    M=mp.matrix([[p*q,p+q],[u*v,u+v]]) # c pq + d(p+q)+e=0 ; subtract
    cc=(u+v)-(p+q); d=p*q-u*v; ee=-(cc*p*q+d*(p+q))
    return mp.matrix([[-d,-ee],[cc,d]])
p=[mob(R[0],R[1],R[2],R[3]),mob(R[0],R[2],R[1],R[3]),mob(R[0],R[3],R[1],R[2])]
for i,j in ((0,1),(0,2),(1,2)):
    print('matter, lifts',i,j,'|MN+NM|/|MN|=',mp.nstr(mp.norm(p[i]*p[j]+p[j]*p[i])/mp.norm(p[i]*p[j]),3))
