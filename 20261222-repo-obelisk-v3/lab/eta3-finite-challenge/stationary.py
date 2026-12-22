from pathlib import Path
import sys
import sympy as s
from mpmath import mp,iv
from fractions import Fraction as Fr
repo=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(repo/'engine/coherent_bridge'))
from verify_eta3_three_mode import bernstein,split_row
mp.dps=iv.dps=70
Z=(r,y,t,g,Q)=s.symbols('r y t g Q');a,b,c=1+r,2-r,1-2*r;p=r*(1-r);l=1-p;f=s.Rational(9,4)-y*y;A=1+Q*t*t/4;lm=Q*t/2+g;O=A*(l+b*b*y*y)-Q*l*l-(3*Q*t/2+g)*p-lm*r*b*b*y*y;n=a*a*(A-lm*(1-r));z=c*c*(A+lm);off=g*a*b*c*y;P=(O+f*n)*(O+f*z)-(f*off)**2
F=[P]+[P.diff(v) for v in Z[:4]];J=[e.diff(v) for e in F for v in Z]
# In the mpmath printer Rational constants go through mpf(), Pow via sqrt etc.; bind all to iv.
def fun(e,ctx):return s.lambdify(Z,e,modules=[{'mpf':ctx.mpf,'sqrt':ctx.sqrt},'mpmath'],cse=True)
S=['.00456189502126753704780852646547831267026544','1.49516882472567709319398344200482964937848','.00502338769662517293226557896174362318440648','.953193199091722331854500057690936027185981','10.0011740538540202312013651245202792592031']
X=[iv.mpf(v) for v in S];rad=iv.mpf('1e-38');box=[x+iv.mpf([-1,1])*rad for x in X];
vals=fun(J,mp)(*map(mp.mpf,S));C0=mp.matrix([vals[i:i+5] for i in range(0,25,5)])**-1
# Treat each binary mpf as exactly the chosen preconditioner.
C=iv.matrix([[iv.mpf(C0[i,j]) for j in range(5)] for i in range(5)]);vals=fun(J,iv)(*box);M=iv.eye(5)-C*iv.matrix([vals[i:i+5] for i in range(0,25,5)])
u=max(sum(abs(M[i,j]).b for j in range(5)) for i in range(5));b0=max(abs(v).b for v in C*iv.matrix(fun(F,iv)(*X)));print('u,b',u,b0,flush=True);assert u<iv.mpf('1e-25') and b0+u*rad<rad
# Use deliberately round rational local rectangle.
rr=('0.00455','0.00458'); yy=('1.49515','1.49519'); V=[iv.mpf(rr),iv.mpf(yy)]+box[2:];assert X[0]-rad>V[0].a and X[0]+rad<V[0].b and X[1]-rad>V[1].a and X[1]+rad<V[1].b
H=O+f*(n+z+s.sqrt((n-z)**2+4*off**2))/2
h,k,m,nd,other=fun([H.diff(r,2),H.diff(r,y),H.diff(y,2),n*z-off**2,2*O+f*(n+z)],iv)(*V);print('h,k,m,detH,detN,other',*[str(u) for u in [h,k,m,h*m-k*k,nd,other]],flush=True);assert h<0 and h*m-k*k>0 and nd<0 and other<0
# Exact positivity certificates outside local rectangle; subdivision tracks exact physical bounds.
R,Y=s.symbols('R Y');subs={r:R/2,y:3*Y/2,Q:s.Rational('10.001174053854020'),t:s.Rational('.005023387696625173'),g:s.Rational('.953193199091722332')};assert box[-1].a>iv.mpf('10.001174053854020');rl,rh=map(Fr,rr);yl,yh=map(Fr,yy)
def cover(T,lo,hi,bot,top,d=0):
 if all(v>0 for row in T for v in row):return 1,0,d
 if rl<=lo<=hi<=rh and yl<=bot<=top<=yh:return 0,1,d
 assert d<100
 tr=d%2==0; nets=zip(*(split_row(row) for row in (zip(*T) if tr else T)));a,b=list(nets);a,b=(list(zip(*a)),list(zip(*b))) if tr else (a,b);mid=(lo+hi)/2 if tr else (bot+top)/2
 l1,l2,ld=cover(a,lo,mid if tr else hi,bot,top if tr else mid,d+1);r1,r2,rd=cover(b,mid if tr else lo,hi,bot if tr else mid,top,d+1);return l1+r1,l2+r2,max(ld,rd)
for e in [-O,-O-f*(n+z),-O-f*n,P]:print('cover',cover(bernstein(e.subs(subs),R,Y),Fr(0),Fr(1,2),Fr(0),Fr(3,2)),flush=True)
