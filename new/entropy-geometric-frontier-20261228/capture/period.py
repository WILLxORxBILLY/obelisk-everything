"""Exact recurrence optimum and its actual two-contact ternary implementation."""
import runpy
from pathlib import Path
R=runpy.run_path(str(Path(__file__).with_name("rig.py")))
globals().update({k:v for k,v in R.items() if not k.startswith('_')})
T=150528
base=Q(36,49)
def bounds(x,slope=False):
    # deficit in nats, ln 2 minus g(sqrt(x)), or its first derivative
    a=sum(x**(j-int(slope))/(2*(2*j-1)*(1 if slope else j))for j in range(1,121))
    return a,a+x**(121-int(slope))/(1-x)
# ln2 = 2 atanh(1/3)
lo=2*sum(Q(1,3)**j/j for j in range(1,100,2))
hi=lo+3*Q(1,3)**101
c,bh=bounds(Q(1,4))
sl,sh=(lo-bh)*Q(4,3),(hi-c)*Q(4,3)
assert bounds(base,True)[0]>hi
def value(j):
    z=base+Q(3*j,T)
    l,r=bounds(z)
    return lo-r+sl*(z-base),hi-l+sh*(z-base)
best,upper=value(108)
assert all(best-value(j)[1]>Q(1,10**11)for j in (107,109))
# A global tangent at the lattice maximum bounds any balanced exceptions.
dl,dh=bounds(base+Q(324,T),True)
drift=max(abs(sl-dh),abs(sh-dl))
assert drift*Q(4,147)<2*(sl-hi)/T
assert value(107)[1]<best and value(109)[1]<best
assert bounds(base+Q(3*107,T),True)[1]<sl and bounds(base+Q(3*109,T),True)[0]>sh
print("Certified j=108, excluded balanced leaves by tangent, and pure sign for dyadic period")
# The permitted traces of T and JT on every rational finite-order cell
assert [Q(i,2)for i in range(-2,3)if (i+2)%2==0]==[Q(-1),Q(0),Q(1)]
def order(z):
    a0,a1=Q(2),2*z
    for it in range(1,13):
        if a1==2:return it
        a0,a1=a1,2*z*a1-a0
assert [order(Q(i,2)) for i in range(-2,3)]==[2,3,4,6,1]
# Forty double negatives are pure. Among doubles send one plus to the
# negative site and twenty-one negatives to the positive site.
pure=set(MINUS[:40]);flip=set(SPLIT[:32]+PLUS[:1]+MINUS[40:61])
G=pack([h[i]^(i%256 in flip) for i in I])
H=pack([i%256 in pure for i in I])
p=pack([i%4<2 for i in I])
assert G^rot(G,256)==p and H==rot(H,256)
def compile_bit(g,A):
    z=solve(piv,g);assert trace(z)==g
    W,e=device(z)
    assert not step(W,0)
    for addr in A:
        for i,x in enumerate(X[addr]):capture(W,e,x,(g>>i)&1,addr,i)
    return dict(rank=rank(g),actor=hex(z),witness=hex(e),word=[hex(x)for x,y in W],bits=expand(g))
reads=[compile_bit(g,[0]) for g in (G,H,p)]+[compile_bit(F,range(1,8))]
def cell(i):
    return (G>>i&1)+(H>>i&1)
def counts(closed):
    return Counter((cell(i),cell((i+256)%512) if closed else 0,h[i])for i in I)
C0=counts(False)
assert [(C0[k,0,0],C0[k,0,1])for k in range(3)]==[(222,74),(34,102),(0,80)]
C1=counts(True)
for x,y in [(0,0),(0,1),(1,0),(1,1),(2,2)]:
    assert C1[x,y,0]+C1[x,y,1]
    assert C1[x,y,0]*C0[x,0,1]==C1[x,y,1]*C0[x,0,0]
assert len(set((x,y)for x,y,_ in C1))==5
# Any single binary optimum at a name would need 128 four-row units there.
assert all((n==0 and m==0) or n+m>108 for n in range(109)for m in range(109)
           if sum(x>0 for x in [n,m,256-3*n-m,256-n-3*m])<=2
           and min(256-3*n-m,256-n-3*m)>=0)
U=Q(324,T);r2=base+U
def objective(j):return density(sqrt(float(base+Q(3*j,T))))+4*j/T*density(Q(1,2))
assert best/hi<float(objective(108))+1e-14 and float(objective(108))-1e-14<upper/lo
print("Active classes 17, target (222,74), (34,102), (0,80). Half closure",
      [(i,j,C1[i,j,0],C1[i,j,1]) for i in range(3) for j in range(3)if C1[i,j,0]+C1[i,j,1]])
print("U",U,"r^2",r2,"S+C %.12f"%objective(108),"period 6, joint period 1536")
print("Ranks",[r["rank"]for r in reads],"PASS")
# A nonlinear comparison bank can close with four labels at the exceptional name.
A4=[None]*512
for i in SPLIT[:60]+MINUS[:20]:
    j=i+256
    if not h[j]:i,j=j,i
    assert h[j]
    A4[i],A4[j]=0,2
for code,pairs in [(0,PLUS[:54]+SPLIT[60:114]),(1,PLUS[54:]+MINUS[20:]+SPLIT[114:])]:
    for i in pairs:A4[i]=A4[i+256]=code
assert None not in A4
Z4=Counter((A4[i],A4[(i+256)%512],h[i]) for i in I)
assert Counter((A4[i],0,h[i])for i in I)==C0
assert len(set((x,y)for x,y,k0 in Z4))==4
assert all(Z4[x,y,0]*C0[x,0,1]==Z4[x,y,1]*C0[x,0,0] for x,y,k0 in Z4)
assert len(set((h[i],h[(i+256)%512])for i in I))==4
assert not {80,136}&{sum((mask>>(i%8)&1)^(top*(i>>3&1)) for i in J)
                     for mask in range(256) for top in [0,1]}
print("Closed minimum across 17 active labels: unrestricted 32, fully retained linear 33")
save('period',dict(reads=reads,nonlinear=A4,vals=[objective(j)for j in range(1025)],U=U,t=r2,
     closed=[[i,j,C1[i,j,0],C1[i,j,1]]for i in range(3)for j in range(3)if C1[i,j,0]+C1[i,j,1]]))
