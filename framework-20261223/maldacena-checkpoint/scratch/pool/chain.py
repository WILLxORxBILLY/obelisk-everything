"""Gluing 2: two links in series, A --(link 1)-- v --(link 2)-- B, the middle vertex contracted.
Two surfaces compete: cut link 1 or cut link 2. Counts in a link = pooled counts (p,q)."""
import sys,time; from glue import *
def link(p,q,m):
    s=np.array([1.0]); 
    for _ in range(m): s=np.kron(s,np.array([p,q],float)/math.hypot(p,q))
    return s
def S(M): 
    x=np.linalg.svd(M,compute_uv=False)**2; return H(x/x.sum())
def turns(m,t,rng):
    """a word of t random turns (1+iP)/sqrt2 on m cells"""
    d=2**m; U=np.eye(d,dtype=complex); idx=np.arange(d)
    pc=np.array([bin(i).count("1") for i in range(d)])
    for _ in range(t):
        x,z=int(rng.integers(d)),int(rng.integers(d))
        ph=(1j)**(bin(x&z).count("1")) * (1-2*(pc[idx&z]&1))     # Hermitian word X^x Z^z
        PU=np.empty_like(U); PU[idx^x]=ph[:,None]*U; U=(U+1j*PU)/math.sqrt(2)
    return U
a34=H([9/25,16/25]); 
if __name__=="__main__" and sys.argv[1]=="one":
    D=np.diag([3.,4.])
    for nm,g in (("straight",np.eye(2)),("with a swap word",np.array([[0,1.],[1,0]])),("with a turn",np.array([[1,1.],[1,-1]])/2**.5)):
        M=D@g@D; print("one piece in series with one piece, glued",nm,": S =",round(S(M),4),"(each link alone 0.9427); size",round((M**2).sum()/625,4))
    for a in((3,4),(5,0)):
        for b in((3,4),(5,0)): M=np.diag(a)@np.diag(b); print("   block",a,b,"size",(M**2).sum()/625,"S",round(S(M.astype(float)),4))
if __name__=="__main__" and sys.argv[1]=="many":
    rng=np.random.default_rng(3)
    print("m pieces per link, middle vertex = a word of turns; S/m, target 0.9427")
    for m in range(1,10):
        reps=8 if m<8 else 2; s=link(3,4,m); v=[]
        for _ in range(reps):
            U=turns(m,4*m+6,rng); v.append(S(s[:,None]*U*s[None,:])/m)
        print("  m",m,"scrambled",round(np.mean(v),4),"+-",round(np.std(v),4)," straight",round(S(np.diag(s*s))/m,4))
if __name__=="__main__" and sys.argv[1]=="move":
    rng=np.random.default_rng(4)
    print("the surface moves: link 1 is (5,5) or (1,7) by its question (1 or 0.1414 bits a piece), link 2 is (3,4)")
    for m in(3,5,7,9):
        U=turns(m,4*m+6,rng); r=[]
        for l1 in((5,5),(1,7)): r.append(round(S(link(*l1,m)[:,None]*U*link(3,4,m)[None,:])/m,4))
        print("  m",m,"S/m by block",r,"  min rule",[round(min(1,a34),4),round(min(H([.02,.98]),a34),4)])
    print("unequal numbers: m1 pieces in link 1, m2=9 in link 2 (extra cells of the vertex start sharp)")
    U=turns(9,42,rng)
    for m1 in(3,5,7,8):
        M=(link(3,4,m1)[:,None]*U[:2**m1]*link(3,4,9)[None,:]); print("  m1",m1,"S/m1",round(S(M)/m1,4))
