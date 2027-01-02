import itertools, sys, math
from multiprocessing import Pool
# words with a phase: (x bits, z bits, k) means i^k X^x Z^z. hermitian words only are asked
def mul(a,b): return (a[0]^b[0],a[1]^b[1],(a[2]+b[2]+2*bin(a[1]&b[0]).count('1'))%4)
om=lambda a,b:(bin(a[0]&b[1]).count('1')+bin(a[1]&b[0]).count('1'))&1
herm=lambda x,z:(x,z,bin(x&z).count('1')%4)
neg=lambda a:(a[0],a[1],(a[2]+2)%4); I4=lambda a,k:(a[0],a[1],(a[2]+k)%4)
turn=lambda y,x:I4(mul(y,x),3) if om(x,y) else x            # U* x U with U = (1 + i y)/root 2
# the register's side: who asks has a pointer pair (p, q) and a reference r of its own
def register(n,held,asks):
    k=len(asks); P=[]
    for j in range(k): s=n+2*j; P.append((herm(0,1<<s),herm(1<<s,0),herm(0,1<<(s+1))))
    R=[]
    for j in range(k):
        w=P[j][0]
        for i in reversed(range(k)): p,q,r=P[i]; w=turn(q,turn(mul(mul(q,asks[i]),r),w))
        R.append(neg(mul(mul(w,P[j][0]),P[j][2])) )       # the answer: minus record times p times r, p and r are held and called plus
    # facts: which products of records are held words; the rest is names, all alike
    base=[(h,0) for h,_ in held]+[(x,0) for p,q,r in P for x in (p,r)]; val=[v for _,v in held]+[0]*(2*k); rows=[]
    B=[]
    def reduce(w,v):
        for (b,bv,piv) in B:
            if (w[0]<<32|w[1])&piv: w=mul(w,b); v^=bv
        return w,v
    for (w,_),v in zip(base,val):
        w,v=reduce(w,v); m=w[0]<<32|w[1]
        if m: piv=m&-m; B[:]=[(mul(b,w),bv^v,pp) if (b[0]<<32|b[1])&piv else (b,bv,pp) for b,bv,pp in B]; B.append((w,v,piv))
    eq=[]
    for c in range(1,1<<k):
        w=(0,0,0); 
        for j in range(k):
            if c>>j&1: w=mul(w,R[j])
        w,v=reduce(w,0)
        if w[0]==0 and w[1]==0:
            assert w[2]%2==0; eq.append((c,v^(w[2]//2)))
    good=[a for a in range(1<<k) if all(bin(a&c).count('1')%2==v for c,v in eq)]; return {a:1/len(good) for a in good}
# quantum mechanics' side: matrices and the trace rule
def mat(w,n):
    N=1<<n; M=[[0]*N for _ in range(N)]
    for c in range(N): M[c^w[0]][c]=(1j**w[2])*(-1)**bin(w[1]&c).count('1')
    return M
def mm(A,B): N=len(A); return [[sum(A[i][l]*B[l][j] for l in range(N) if A[i][l]) for j in range(N)] for i in range(N)]
def proj(w,s,n): M=mat(w,n); N=1<<n; return [[((i==j)+(-1)**s*M[i][j])/2 for j in range(N)] for i in range(N)]
def quantum(n,held,asks):
    N=1<<n; rho=[[(i==j)/N+0j for j in range(N)] for i in range(N)]
    for h,v in held: p=proj(h,v,n); rho=mm(mm(p,rho),p)
    t=sum(rho[i][i] for i in range(N)).real; out={}
    def go(r,k,a):
        if k==len(asks): x=sum(r[i][i] for i in range(N)).real/t; out.__setitem__(a,x) if x>1e-12 else None; return
        for s in (0,1): p=proj(asks[k],s,n); go(mm(mm(p,r),p),k+1,a|s<<k)
    go(rho,0,0); return out
def job(a):
    n,held,L,first=a; W=[herm(x,z) for x in range(1<<n) for z in range(1<<n) if x|z]; bad=cnt=0; kinds={}
    for asks in itertools.product(W,repeat=L-1):
        asks=(first,)+asks; A=register(n,held,asks); B=quantum(n,held,asks); cnt+=1
        bad+=not (set(A)==set(B) and all(abs(A[k]-B[k])<1e-9 for k in A)); kinds[len(A)]=kinds.get(len(A),0)+1
    return cnt,bad,kinds
if __name__=='__main__':
    J=[]
    for n,L in ((1,4),(2,3)):
        W=[herm(x,z) for x in range(1<<n) for z in range(1<<n) if x|z]; H=[[]]+[[(w,v)] for w in W for v in (0,1)]
        if n==2: 
            full=[[(a,0),(b,1)] for a,b in itertools.combinations(W,2) if not om(a,b)]; H=[[]]+[[(w,1)] for w in W]+full
        J+=[(n,h,L,f) for h in H for f in W]
    with Pool(4) as p: R=p.map(job,J,chunksize=8)
    for n in (1,2): S=[r for r,j in zip(R,J) if j[0]==n]; print(n,'pair(s): cases',sum(s[0] for s in S),', different from quantum mechanics',sum(s[1] for s in S))
