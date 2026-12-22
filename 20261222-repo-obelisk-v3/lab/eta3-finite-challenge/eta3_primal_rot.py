"""Exact rational entire-box certificate, finite eta=3 four-mode response. Requires SymPy."""
from fractions import Fraction as F
from math import isqrt
import sympy as sp,sys
Q=F(sys.argv[1] if len(sys.argv)>1 else '10.0015'); h=F(3,2); H=h*h; g=F('.9532'); ga=F('-.815'); t=F('.00502'); l=Q*t/2; A=1+Q*t*t/4
b,w,p=sp.symbols('b w p'); k=1-b; ell=1-b+3*b*b/4+w*w; W2=b*b/2+2*w*w
J=3*b-3*b*b+3*b**3/4-3*b*w*w
O=A*(ell+(2-b)**2*H)-Q*ell**2-l*(J+b*(2-b)**2*H)-g*b*(k+(2-b)**2*H)+ga*W2*(k+(2-b)**2*H)+(A+l*b)*4*H*w*w
S=-(2-b)**2*(A-b*(g+l)+ga*W2)
ratio=F('.716'); den=1+ratio**2; gp=g+ga*p
n=(1-p)**2*(A-l*(1+p)-gp*k);m=(k+p)**2*(A+l*(k-p)+gp); off=gp*(2-b)*(1-p)*(k+p)*h
nn=(ratio**2*n+m+2*ratio*off)/den;mm=(n+ratio**2*m-2*ratio*off)/den;cross=(ratio*(n-m)+(1-ratio**2)*off)/den
# Substitute p=-b/2 +- w exactly, bound monomials by positive box endpoints.
def terms(x):return [(F(int(c.p),int(c.q)),i,j) for (i,j),c in sp.Poly(x,b,w).terms()]
O,S=terms(O),terms(S); polys=[terms(poly.subs(p,-b/2+w)) for poly in (nn,mm,cross)]
count=0; maximumdepth=0
def prove(B,C,W,V,D,E,depth=0):
 global count,maximumdepth
 count+=1; maximumdepth=max(maximumdepth,depth)
 bl=[B**i for i in range(7)];bu=[C**i for i in range(7)];wl=[W**i for i in range(7)];wu=[V**i for i in range(7)]
 def upper(P,sg=1,sign=1):return sum((x*bl[i]*wl[j] if x<0 else x*bu[i]*wu[j]) for c,i,j in P for x in [sign*(sg if j%2 else 1)*c])
 o=upper(O);s=upper(S); pmin=-C/2-V;pmax=-B/2+V; minimum=(g+ga*pmax)*(2-C)*(1-pmax)*(1-C+pmin);maximum=(g+ga*pmin)*(2-B)*(1-pmin)*(1-B+pmax)
 # delta/(h+y) in [D/3,E/(1.5+1.456)], even on full starting box.
 lo=minimum*D/3;hi=maximum*E/F('2.956');bound=[]
 for sg in (1,-1):
  a=upper(polys[0],sg)-2*ratio*lo/den; m=upper(polys[1],sg)+2*ratio*hi/den
  assert m<0
  z=max(upper(polys[2],sg)-(1-ratio**2)*lo/den,upper(polys[2],sg,-1)+(1-ratio**2)*hi/den)
  bound.append(a+z*z/(-m))
 slope=s+max(0,*bound)
 if o+(E if slope>0 else D)*slope<0:return
 if depth>48:raise RuntimeError((B,C,W,V,D,E))
 sizes=[(C-B)*4,V-W,(E-D)/5];i=sizes.index(max(sizes));L=[B,C,W,V,D,E]; mid=(L[2*i]+L[2*i+1])/2
 for j in (1,0):
  N=L[:];N[2*i+j]=mid;prove(*N,depth+1)
prove(F(0),F('.02445'),F(0),F('.02995'),F(0),H-F('1.456')**2)
print('F4 <',Q,'; rational boxes:',count,'; max depth:',maximumdepth)
