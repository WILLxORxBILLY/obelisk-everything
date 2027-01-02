exec(open('two.py').read().split("w4,i4,g4,mul4")[0])
w2,i2,g2,mul2=stab_rows(2); S2=allstates(g2,2,mul2)
w3,i3,g3,mul3=stab_rows(3); S3=allstates(g3,3,mul3); print('3-pair answers',len(S3))
w4,i4,g4,mul4=stab_rows(4); S4=allstates(g4,4,mul4)
i1={c:k for k,c in enumerate('IXYZ')}
M=[kr(w) for w in w2]
def table(rho): return np.array([np.trace(rho@m).real for m in M])
def one(c): return min(sum(s*c[i2[w]] for w,s in st.items()) for st in S2)
T3=np.zeros((len(S3),16,4)); 
for a,st in enumerate(S3):
    for w,s in st.items(): T3[a,i2[w[:2]],i1[w[2]]]=s
T4=np.zeros((len(S4),16,4,4),np.int8)
for a,st in enumerate(S4):
    for w,s in st.items(): T4[a,i2[w[:2]],i1[w[2]],i1[w[3]]]=s
def h1(c):
    v=np.einsum('aij,i->aj',T3,c); return (v[:,0]-np.linalg.norm(v[:,1:],axis=1)).min()
def h2(c,rng,starts=40):
    v=np.einsum('aijk,i->ajk',T4,c); best=v[:,0,0].min()
    for _ in range(starts):
        n=rng.normal(size=3); n/=np.linalg.norm(n); y=np.concatenate([[1],n]); Y=np.tile(y,(len(v),1))
        for _ in range(12):
            u=np.einsum('ajk,ak->aj',v,Y); nn=np.linalg.norm(u[:,1:],axis=1)+1e-15; X=np.concatenate([np.ones((len(v),1)),-u[:,1:]/nn[:,None]],1)
            u=np.einsum('ajk,aj->ak',v,X); nn=np.linalg.norm(u[:,1:],axis=1)+1e-15; Y=np.concatenate([np.ones((len(v),1)),-u[:,1:]/nn[:,None]],1)
        best=min(best,(u[:,0]-np.linalg.norm(u[:,1:],axis=1)).min())
    return best
A=np.zeros((len(S4),16),int); B=np.zeros_like(A); C=np.zeros((len(S4),16))
for a,st in enumerate(S4):
    for b,(w,s) in enumerate(st.items()): A[a,b]=i2[w[:2]]; B[a,b]=i2[w[2:]]; C[a,b]=s
def two(c): return (C*c[A]*c[B]).sum(1).min()
rng=np.random.default_rng(3); left=[]
for _ in range(400):
    G=rng.normal(size=(4,4))+1j*rng.normal(size=(4,4)); q,_r=np.linalg.qr(G)
    eps=rng.uniform(.005,.2); l=rng.dirichlet(np.ones(3))*(1+eps); rho=q@np.diag([*l,-eps])@q.conj().T
    c=table(rho)
    if one(c)>=0 and two(c)>=0: left.append((eps,c))
print('pass two copies:',len(left)); a=[(e,c) for e,c in left if h1(c)>=0]; print('also pass one ball helper:',len(a))
b=[]
for e,c in a:
    m=h2(c,rng,6)
    if m>=-1e-12: b.append((round(e,4),round(m,5)))
print('also pass two ball helpers:',len(b),b[:12],round(time.time()-t0,1),'s')
