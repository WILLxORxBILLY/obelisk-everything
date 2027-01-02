import itertools, numpy as np, time
t0=time.time()
src=open('explore.py').read(); src=src[:src.index("words,idx,groups,mul=stab_rows(2); print(")]; exec(src)
def signs(gr,n,mul):
    gens=[];span={'I'*n:1}
    for w in gr:
        if w in span: continue
        gens.append(w)
        for g,s in list(span.items()):
            k,r=mul((s,g),(1,w)); span[r]=k.real
    return gens,span
def allstates(groups,n,mul):
    out=[]
    for gr in groups:
        gens,span=signs(sorted(gr),n,mul); co={'I'*n:0}
        for i,g in enumerate(gens):
            for w in list(co): co[mul((1,w),(1,g))[1]]=co[w]|(1<<i)
        for ch in range(1<<len(gens)): out.append({w:span[w]*(-1)**bin(co[w]&ch).count('1') for w in span})
    return out
w4,i4,g4,mul4=stab_rows(4); S4=allstates(g4,4,mul4); print('4-pair states',len(S4),round(time.time()-t0,1),'s')
w2,i2,g2,mul2=stab_rows(2); S2=allstates(g2,2,mul2)
A=np.zeros((len(S4),16),int); B=np.zeros_like(A); C=np.zeros((len(S4),16))
for a,st in enumerate(S4):
    for b,(w,s) in enumerate(st.items()): A[a,b]=i2[w[:2]]; B[a,b]=i2[w[2:]]; C[a,b]=s
def two(c): return (C*c[A]*c[B]).sum(1).min()
def one(c): return min(sum(s*c[i2[w]] for w,s in st.items()) for st in S2)
M=[kr(w) for w in w2]
def table(rho): return np.array([np.trace(rho@m).real for m in M])
c=np.zeros(16); c[i2['II']]=1
for w in('XI','YI','ZI','IX','IY','IZ'): c[i2[w]]=.5
for w in('XX','YZ','ZY'): c[i2[w]]=1
print("step 67 two-cell table: one copy min",one(c),"two copies min",two(c),"eig",np.linalg.eigvalsh(sum(ci*m for ci,m in zip(c,M))/4)[0])
rng=np.random.default_rng(3); passed=0; n=0; ex=None
for _ in range(400):
    G=rng.normal(size=(4,4))+1j*rng.normal(size=(4,4)); q,_r=np.linalg.qr(G)
    eps=rng.uniform(.005,.2); l=rng.dirichlet(np.ones(3))*(1+eps); rho=q@np.diag([*l,-eps])@q.conj().T
    c=table(rho)
    if one(c)<0: continue
    n+=1; m=two(c)
    if m>=0: passed+=1; ex=(eps,m)
print('non-quantum two-pair tables that pass every word answer on one copy:',n,'; that also pass on two copies:',passed,ex)
