"""Step 82: one helper for each word (Helpers.lean).
1. The joint question is a word question, and it asks the record u(x) = T t(x)^(N/2), exactly, in whole numbers (Gaussian integers).
2. Any record of 1 to 4 pairs with no zero entry is reached by 2^n - 1 helpers with tables on the ball (floating point).
3. Two pairs: two helpers are not enough (a table that passes them), three refuse it.
4. One kind of helper, 3-4-5, refuses every bad table of the sample of step 80."""
import itertools, random
import numpy as np
MUL={}
for c in 'IXYZ': MUL[('I',c)]=(0,c); MUL[(c,'I')]=(0,c); MUL[(c,c)]=(0,'I')
for a,b,c in(('X','Y','Z'),('Y','Z','X'),('Z','X','Y')): MUL[(a,b)]=(1,c); MUL[(b,a)]=(3,c)
def mul(u,v):
    k=u[0]+v[0]; r=''
    for a,b in zip(u[1],v[1]): j,c=MUL[(a,b)]; k+=j; r+=c
    return (k%4,r)
def silent(u,v): return sum(a!='I' and b!='I' and a!=b for a,b in zip(u,v))%2==0
dot=lambda s,x:bin(s&x).count('1')%2
def question(n):
    """helper s agrees with word s; and the n joint words 'X at pair i and at every helper whose word contains pair i'"""
    N=2**n; S=range(1,N); g=[]
    for s in S: g.append(''.join('Z' if s>>i&1 else 'I' for i in range(n))+''.join('Z' if r==s else 'I' for r in S))
    for i in range(n): g.append(''.join('X' if j==i else 'I' for j in range(n))+''.join('X' if r>>i&1 else 'I' for r in S))
    span={'I'*(n+N-1):1}
    for w in g:
        for x,s in list(span.items()):
            k,r=mul((0,x),(0,w)); assert k%2==0; span[r]=s*(1 if k==0 else -1)
    return g,span
gm=lambda a,b:(a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]); cj=lambda a:(a[0],-a[1])
def act(w,x,n):                               # word w on string x: (power of i, new string); pair j is bit j
    k=0
    for j,c in enumerate(w):
        b=x>>j&1
        if c=='X': x^=1<<j
        elif c=='Y': k+=1+2*b; x^=1<<j
        elif c=='Z': k+=2*b
    return k%4,x
PH=[(1,0),(0,1),(-1,0),(0,-1)]
def reading(u,w,n):                           # u^+ w u, a whole number
    r=(0,0)
    for x in range(2**n):
        k,y=act(w,x,n); z=gm(gm(cj(u[y]),PH[k]),u[x]); r=(r[0]+z[0],r[1]+z[1])
    assert r[1]==0; return r[0]
def answers(n):
    """every complete word answer of n pairs, as {word: sign}"""
    W=[''.join(t) for t in itertools.product('IXYZ',repeat=n)]; done=set(); groups=set()
    def rec(g):
        if len(g)==2**n: groups.add(g); return
        for w in W:
            if w in g or not all(silent(w,x) for x in g): continue
            f=g|frozenset(mul((0,x),(0,w))[1] for x in g)
            if f not in done: done.add(f); rec(f)
    rec(frozenset(['I'*n])); out=[]
    for g in sorted(groups,key=sorted):       # sorted, so that every run gives the same sample
        span={'I'*n:(0,0)}; k=0
        for w in sorted(g):
            if w in span: continue
            for x,(s,co) in list(span.items()):
                p,r=mul((2*s,x),(0,w)); assert p%2==0; span[r]=(p//2,co|1<<k)
            k+=1
        for ch in range(1<<k): out.append({w:1-2*((s+bin(co&ch).count('1'))%2) for w,(s,co) in span.items()})
    return out
def main():
    ok=True
    def say(n,g):
        nonlocal ok; ok&=bool(g); print(('PASS ' if g else 'FAIL ')+n)
    rng=random.Random(2)
    for n in(1,2,3):
        N=2**n; g,span=question(n); fine=all(silent(a,b) for a in g for b in g) and len(span)==2**len(g)==2**(n+N-1)
        good=True; words=[''.join(t) for t in itertools.product('IXYZ',repeat=n)]
        for _ in range({1:40,2:20,3:2}[n]):
            t=[(rng.randint(-2,2),rng.randint(-2,2)) for _ in range(N)]
            t=[a if a!=(0,0) else (1,0) for a in t]
            H=[]
            for s in range(1,N):
                p=q=(1,0)
                for x in range(N):
                    if dot(s,x): q=gm(q,t[x])
                    else: p=gm(p,t[x])
                H.append((p,q))
            T=(1,0)
            for a in t: T=gm(T,a)
            u=[]
            for x in range(N):
                r=(1,0)
                for _ in range(N//2): r=gm(r,t[x])
                for _ in range(N//2-1): r=gm(r,T)
                u.append(r)
            table={w:rng.randint(-3,3) for w in words}; ht=[{c:reading(h,c,1) for c in 'IXYZ'} for h in H]
            conj=lambda c:-1 if c=='Y' else 1     # the helper holds the mirror record, so that the pair is asked u itself
            left=0
            for w,s in span.items():
                a=table[w[:n]]*s
                if a:
                    for c,h in zip(w[n:],ht): a*=h[c]*conj(c)
                left+=a
            right=sum(table[w]*reading(u,w,n) for w in words)
            good&=left*N==right*2**(N-1)          # left / 2^(n+N-1) = share of the joint answer; right / 2^n = the share of u; the joint answer holds u with weight 1/N
        say('%d pair(s), %d helper(s): a word question, %d silent joint words; it asks u(x) = T^(N/2-1) t(x)^(N/2) exactly'%(n,N-1,len(g)), fine and good)
    # a turn that mixes only the entries a and b of a record is a sum of 2^(n-1) mutually silent words, each with weight +1 or -1
    for n in(1,2,3):
        N=2**n; words=[''.join(t) for t in itertools.product('IXYZ',repeat=n)]; good=True
        for a in range(N):
            for b in range(a):
                hit=[]
                for w in words:           # trace of w times i(|b><a| - |a><b|)
                    tot=(0,0)
                    for x,y,c in((a,b,(0,1)),(b,a,(0,-1))):
                        k,z=act(w,y,n)
                        if z==x: r=gm(PH[k],c); tot=(tot[0]+r[0],tot[1]+r[1])
                    if tot!=(0,0): hit.append(w); good&=tot in((2,0),(-2,0))
                good&=len(hit)==N//2 and all(silent(u,v) for u in hit for v in hit)
        say('%d pair(s): the turn that mixes just two entries of a record is made of %d mutually silent words'%(n,N//2), good)
    rg=np.random.default_rng(0)
    for n in(1,2,3,4):
        N=2**n; miss=gap=0
        for _ in range(50):
            u=rg.normal(size=N)+1j*rg.normal(size=N); u/=np.linalg.norm(u); L=np.log(u); v=np.ones(N,complex)
            for s in range(1,N):
                chi=np.array([1-2*dot(s,x) for x in range(N)]); d=(chi*L).sum()/N; v*=np.exp(d*chi)
                p,q=np.exp(d),np.exp(-d); k=abs(p)**2+abs(q)**2; h=[2*(p.conjugate()*q).real/k,2*(p.conjugate()*q).imag/k,(abs(p)**2-abs(q)**2)/k]; gap=max(gap,abs(np.dot(h,h)-1))
            miss=max(miss,1-abs(np.vdot(u,v))/np.linalg.norm(v))
        say('%d pair(s): 50 random records, each reached by %d helpers on the ball'%(n,N-1), miss<1e-12 and gap<1e-12)
    # 3 and 4: the bad two-pair tables of step 80
    P={'I':np.eye(2),'X':np.array([[0,1],[1,0]]),'Y':np.array([[0,-1j],[1j,0]]),'Z':np.diag([1,-1])}
    W=[''.join(t) for t in itertools.product('IXYZ',repeat=2)]; M=[np.kron(P[w[0]],P[w[1]]) for w in W]
    ALL=answers(4); I1={c:i for i,c in enumerate('IXYZ')}; I2={w:i for i,w in enumerate(W)}
    T4=np.zeros((len(ALL),16,4,4),np.int8)
    for a,st in enumerate(ALL):
        for w,sg in st.items(): T4[a,I2[w[:2]],I1[w[2]],I1[w[3]]]=sg
    low=lambda v:(v[:,0]-np.linalg.norm(v[:,1:],axis=1)).min()
    def best(v): d=np.linalg.norm(v[:,1:],axis=1)+1e-15; return np.concatenate([np.ones((len(v),1)),-v[:,1:]/d[:,None]],1)
    def two_helpers(rho,starts):
        c=np.array([np.trace(rho@m).real for m in M]); v=np.einsum('aijk,i->ajk',T4,c); m=9
        for _ in range(starts):
            h=rg.normal(size=(len(v),3)); Y=np.concatenate([np.ones((len(v),1)),h/np.linalg.norm(h,axis=1)[:,None]],1)
            for _ in range(25):
                X=best(np.einsum('ajk,ak->aj',v,Y)); r=np.einsum('ajk,aj->ak',v,X); Y=best(r)
            m=min(m,low(r))
        return m
    G=rg.normal(size=(4,4))+1j*rg.normal(size=(4,4)); u=np.linalg.qr(G)[0][:,0]; UU=np.outer(u,u.conj())
    d=1e-3; rho=(np.eye(4)-(1+d)*UU)/(3-d); m2=two_helpers(rho,12)
    say('two pairs: the table (1 - (1+d)uu+)/(3-d), d = 0.001, passes two helpers (no negative share found), and u itself, asked by three helpers, gets %.5f'%((u.conj()@rho@u).real), m2>-1e-9 and (u.conj()@rho@u).real<0)
    th=np.arctan2(4,3); K=np.arange(-200,201)
    def only345(rho,tries=12):                 # part turns whose angles are whole multiples of the 3-4-5 angle
        for t in range(tries):
            q=np.random.default_rng(t); v=np.linalg.eigh(sum(q.choice([1,-1])*M[i] for i in ((15,12,3) if t%2 else (5,10,1))))[1][:,-1].astype(complex); used=0
            for _ in range(6):
                for i in q.permutation(np.arange(1,16)):
                    w=1j*M[i]@v; a,b,x=(v.conj()@rho@v).real,(w.conj()@rho@w).real,(v.conj()@rho@w).real; f=K*th/2
                    val=np.cos(f)**2*a+np.sin(f)**2*b+2*np.sin(f)*np.cos(f)*x; val=val+1e-6*abs(K); j=val.argmin(); v=np.cos(f[j])*v+np.sin(f[j])*w; used+=abs(int(K[j]))
                    if (v.conj()@rho@v).real<-1e-9: return used
        return None
    q=np.random.default_rng(3); L2=np.array([[I2[w[:2]] for w in st] for st in ALL]); R2=np.array([[I2[w[2:]] for w in st] for st in ALL]); SG=np.array([list(st.values()) for st in ALL]); A2=answers(2); used=[]
    for _ in range(300):
        G=q.normal(size=(4,4))+1j*q.normal(size=(4,4)); Q=np.linalg.qr(G)[0]; e=q.uniform(.005,.2)
        rho=Q@np.diag([*(q.dirichlet(np.ones(3))*(1+e)),-e])@Q.conj().T; c=np.array([np.trace(rho@m).real for m in M])
        if min(sum(s*c[I2[w]] for w,s in st.items()) for st in A2)<0 or (SG*c[L2]*c[R2]).sum(1).min()<0: continue
        used.append(only345(rho))
    say('two pairs: the %d bad tables that pass two copies are all refused by helpers of one kind, 3-4-5'%len(used), None not in used)
    z=np.sort(np.mod(np.arange(1,2001)*th,2*np.pi)); gap=np.diff(np.append(z,z[0]+2*np.pi)).max()
    say('the first 2000 powers of 3+4i leave no gap wider than %.2f degrees'%np.degrees(gap), gap<np.radians(1))
    print('ALL PASS' if ok else 'SOME FAIL'); return ok
if __name__=='__main__': raise SystemExit(0 if main() else 1)
