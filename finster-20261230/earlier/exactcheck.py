"""Exact check of the two-valued theorem in SIX.md. Python fractions only: no floating point in the proof part.
Points x = 1 + s U with U^2 = 1, tr U = 0, radius s >= 1 free for every point.  w = 1/s.
usage: python3 exactcheck.py certificate_3_25.json"""
import json, sys
from fractions import Fraction as F
from math import comb, lcm
D=json.load(open(sys.argv[1])); k=F(D['kappa']); V=F(16,5)+F(144,5)*k
# polynomials in w,w' : {(i,j): coefficient}
def mul(p,q):
    o={}
    for a,x in p.items():
        for b,y in q.items(): m=(a[0]+b[0],a[1]+b[1]); o[m]=o.get(m,0)+x*y
    return {m:v for m,v in o.items() if v}
def lin(*t):
    o={}
    for c,p in t:
        for m,v in p.items(): o[m]=o.get(m,0)+c*v
    return {m:v for m,v in o.items() if v}
P={}
for (nm,(i,j)),v in zip(D['names'],D['x']):
    q=P.setdefault(nm,{}); q[(i,j)]=F(v); q[(j,i)]=F(v)
one={(0,0):F(1)}; u={(1,1):F(1)}; d1=lin((1,one),(-2,u)); d1=mul(d1,d1); d2={(2,0):F(1),(1,1):F(-2),(0,2):F(1)}
a1=mul(u,P['a1t']); b1=mul(u,P['b1t']); a2=lin((1,mul(d1,P['A2'])),(1,mul(d2,P['B2']))); ra=lin((1,mul(d1,P['SA'])),(1,mul(d2,P['SB']))); rb=lin((1,mul(d1,P['TA'])),(1,mul(d2,P['TB']))); b2=P['b2']
a0=lin((1,one),(-1,a1),(-1,a2),(-1,ra)); b0=lin((1,one),(-1,b1),(-1,b2),(-1,rb))
# ---- step 1: weights a0,a1,a2,b0,b1,b2 >= 0 and sums <= 1 on [0,1]^2, by exact Bernstein subdivision
def positive(p):
    n=max(max(m) for m in p); C=[[F(0)]*(n+1) for _ in range(n+1)]
    for (i,j),v in p.items():
        for a in range(i,n+1):
            for b in range(j,n+1): C[a][b]+=v*F(comb(a,i)*comb(b,j),comb(n,i)*comb(n,j))
    L=lcm(*[v.denominator for r in C for v in r]); todo=[([[int(v*L) for v in r] for r in C],0,0)]; boxes=0
    def cut(r):
        l,h,t=[],[],r[:]
        for s in range(len(r)): l.append(t[0]<<(len(r)-1-s)); h.append(t[-1]<<(len(r)-1-s)); t=[x+y for x,y in zip(t,t[1:])]
        return l,h[::-1]
    while todo:
        C,ax,dep=todo.pop(); boxes+=1
        if min(map(min,C))>0: continue
        if min(C[0][0],C[0][-1],C[-1][0],C[-1][-1])<=0 or dep>24: return False
        M=C if ax else [list(r) for r in zip(*C)]; S=[cut(r) for r in M]
        for h in (0,1): N=[s[h] for s in S]; todo.append((N if ax else [list(r) for r in zip(*N)],1-ax,dep+1))
    return boxes
parts=dict(P); parts.update(a0=a0,b0=b0); res={n:positive(p) for n,p in parts.items()}; ok1=all(res.values())
print('1. every weight positive on the square, both sums <= 1:',ok1,'(boxes',sum(int(v) for v in res.values()),')')
# ---- step 2: K = sum (a_i s + b_i (1-s)) E_i with s=(1+c)/2, written in 1,c,cc,y,ccc,cy
al=(1+4*k)/6; G=mul({(0,0):F(1),(2,0):F(-1)},{(0,0):F(1),(0,2):F(-1)}); sq={(2,0):F(1),(0,2):F(1)}
T={'1':lin((16,mul(u,u))),'c':lin((32,u)),'cc':lin((16,one))}; Q={'1':lin((4,mul(u,u)),(4,sq)),'c':lin((16,u)),'y':lin((4,one))}
def E(ct,cq,cg):
    o={}
    for c,p in ((ct,T),(cq,Q),(cg,{'1':G})):
        for m,v in p.items(): o[m]=lin((1,o.get(m,{})),(c,v))
    return o
Es=[E(al,al,-4*(1-al)),E(0,3*al,-4*(1-3*al)),E(0,0,16*k)]; up={'1':'c','c':'cc','cc':'ccc','y':'cy'}; K={}
for a,b,e in zip((a0,a1,a2),(b0,b1,b2),Es):
    ev=lin((F(1,2),a),(F(1,2),b)); od=lin((F(1,2),a),(F(-1,2),b))
    for m,v in e.items(): K[m]=lin((1,K.get(m,{})),(1,mul(ev,v))); K[up[m]]=lin((1,K.get(up[m],{})),(1,mul(od,v)))
# zonal functions: H=8cc+2y-2/5 (dim 84), Z=8cc-2y-2/3 (20), J=cZ-4/3 c (175), I=cH-36/35 c-J (300)
g=lambda m:K.get(m,{}); cH=lin((F(1,16),g('ccc')),(F(1,4),g('cy'))); cZ=lin((F(1,16),g('ccc')),(F(-1,4),g('cy')))
N={'1 ':lin((1,g('1')),(F(1,15),g('cc')),(F(-1,15),g('y')),(-V,mul(u,u))),'15':lin((1,g('c')),(F(1,15),g('ccc')),(F(-1,15),g('cy')),(F(36,35),cH),(F(4,3),cZ)),'84':lin((F(1,16),g('cc')),(F(1,4),g('y'))),'20':lin((F(1,16),g('cc')),(F(-1,4),g('y'))),'300':cH,'175':lin((1,cH),(1,cZ))}
def psd(p):
    n=max(max(m) for m in p)+1; M=[[p.get((i,j),F(0)) for j in range(n)] for i in range(n)]; rank=0
    for i in range(n):
        d=M[i][i]
        if d<0: return None
        if d==0:
            if any(M[i]): return None
            continue
        rank+=1
        for r in range(i+1,n):
            f=M[r][i]/d
            if f: M[r]=[x-f*y for x,y in zip(M[r],M[i])]
        for r in range(i+1,n): M[i][r]=F(0)
    return rank,n
R={m:psd(p) for m,p in N.items()}; ok2=all(R.values()); print('2. every level of K - V is positive (rank, size):',ok2,{f'dim {m.strip()}':r for m,r in R.items()})
ok3=all(p[m]==p.get((m[1],m[0])) for p in N.values() for m in p); print('3. kernels symmetric:',ok3)
print('RESULT:','PROVED' if ok1 and ok2 and ok3 else 'NOT PROVED',f'- at kappa = {k}, every finite set of points 1 + sU has action >= {V} = {float(V):.4f}, the value of the ten words')
if len(sys.argv)>2: # optional floating point cross-check of the formulas used above
    import numpy as np; r=np.random.default_rng(0); W=[];act=9
    ev=lambda p,a,b:sum(float(v)*a**i*b**j for (i,j),v in p.items()); bad=0;low=9
    for _ in range(3000):
        Us=[(lambda q:q@np.diag([1,1,-1,-1])@q.conj().T)(np.linalg.qr(r.normal(size=(4,4))+1j*r.normal(size=(4,4)))[0]) for _ in range(2)]; w,z=r.uniform(.05,1,2); x,y=np.eye(4)+Us[0]/w,np.eye(4)+Us[1]/z; l=abs(np.linalg.eigvals(x@y)); L=((l**2).sum()-(.25-float(k))*l.sum()**2)*(w*z)**2; c=np.trace(Us[0]@Us[1]).real/4; Y=np.trace(Us[0]@Us[1]@Us[0]@Us[1]).real/4
        f={'1':1,'c':c,'cc':c*c,'y':Y,'ccc':c**3,'cy':c*Y}; k1=sum(ev(p,w,z)*f[m] for m,p in K.items()); H=8*c*c+2*Y-.4;Z=8*c*c-2*Y-2/3;J=c*Z-4/3*c;I=c*H-36/35*c-J; k2=sum(ev(N[m],w,z)*h for m,h in zip(N,(1,c,H,Z,I,J)))+float(V)*(w*z)**2; bad=max(bad,abs(k1-k2)); low=min(low,L-k1)
    print('float cross-check: two forms of K agree to %.0e; least L-K on 3000 random pairs %.1e'%(bad,low))
