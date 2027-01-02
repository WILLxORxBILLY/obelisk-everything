import itertools, numpy as np
I=np.eye(2,dtype=complex);X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);Y=1j*X@Z
P={'I':I,'X':X,'Y':Y,'Z':Z}
k=lambda s:P[s[0]] if len(s)==1 else np.kron(P[s[0]],k(s[1:]))
eq=lambda a,b:np.allclose(a,b)
print("== 1. sign law and the one identity")
A1,A2,B1,B2=k('ZI'),k('IZ'),k('XI'),k('IX')
print(" (A1A2)(B1B2) = -(A1B2)(B1A2):",eq((A1@A2)@(B1@B2),-(A1@B2)@(B1@A2)))
print("== 2. value assignments v(gh)=v(g)v(h) for commuting g,h")
def count(n,op):
    W=[''.join(w) for w in itertools.product('IXYZ',repeat=n)][1:]; ix={w:i for i,w in enumerate(W)}
    M={w:k(w) for w in W}; L=[]
    for a,b in itertools.combinations(W,2):
        if eq(M[a]@M[b],M[b]@M[a]):
            pr=M[a]@M[b]
            for c in W:
                if eq(pr,M[c]) or eq(pr,-M[c]):
                    if a<b<c or True:
                        s=0 if eq(pr,M[c]) else 1
                        key=tuple(sorted((ix[a],ix[b],ix[c]))); L.append((key,s))
    L=sorted(set(L)); best=0;sat=0
    if len(W)<=15:
        v=np.arange(2**len(W),dtype=np.int64); tot=np.zeros(len(v),int)
        for (a,b,c),s in L: tot+= (((v>>a)^(v>>b)^(v>>c))&1)==(s if op=='signed' else 0)
        best=tot.max(); sat=(tot==len(L)).sum()
    return len(L),int(best),int(sat)
for n in(1,2):
    for op in('signed','unsigned'):
        l,b,s=count(n,op); print(f" cells={n} {op:8}: commuting triples={l}, most satisfied={b}, full assignments={s}")
print("== 3. does the central-sign bit matter? all 16 refinements q on two cells")
# extension with squares given by q: words w(v), w(v)^2=(-1)^q(v); cochain beta_q with antisym part B. Choose lifts i^{..}; test solvability over U(1)
def B(v,w): return (v[0]*w[1]+v[1]*w[0]+v[2]*w[3]+v[3]*w[2])%2
V=list(itertools.product((0,1),repeat=4))
def solvable(lin):
    # beta(v,w)=v0 w1+v2 w3 + sum lin_i v_i w_i : bilinear, polar form B, diagonal q
    bt=lambda v,w:(v[0]*w[1]+v[2]*w[3]+sum(l*a*b for l,a,b in zip(lin,v,w)))%2
    # values in Z4 (powers of i): x(v)+x(w)+2*bt = x(v+w) for commuting v,w. solve mod 4 by propagation over generators
    n=0
    for g in itertools.product(range(4),repeat=4):
        # brute force: values on 15 nonzero elements determined? use backtracking on basis + the products
        val={(0,0,0,0):0}
        basis=[(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1)]
        for b,x in zip(basis,g): val[b]=x
        ok=True;ch=True
        while ch and ok:
            ch=False
            for v in list(val):
                for w in list(val):
                    if B(v,w)==0:
                        u=tuple((a+b)%2 for a,b in zip(v,w)); t=(val[v]+val[w]+2*bt(v,w))%4
                        if u in val:
                            if val[u]!=t: ok=False;break
                        else: val[u]=t;ch=True
                if not ok:break
        if ok: # any unfilled elements (e.g. XZ on one cell) -> try all
            miss=[u for u in V if u not in val]
            for ex in itertools.product(range(4),repeat=len(miss)):
                vv=dict(val);vv.update(zip(miss,ex))
                if all((vv[v]+vv[w]+2*bt(v,w)-vv[tuple((a+b)%2 for a,b in zip(v,w))])%4==0 for v in V for w in V if B(v,w)==0): n+=1
    return n
print(" solutions for each of 16 refinements:",[solvable(l) for l in itertools.product((0,1),repeat=4)])
print("== 4. PBR with |0>,|+> ('is','both') by adaptive words")
ze=np.array([1,0],complex);pl=np.array([1,1],complex)/2**.5
st={(a,b):np.kron(a_,b_) for a,a_ in(('is',ze),('both',pl)) for b,b_ in(('is',ze),('both',pl))}
pr=lambda w,s:(np.eye(4)+s*k(w))/2
out={'YY=+,XX=+,ZZ=-':pr('YY',1)@pr('XX',1),'YY=+,XX=-,ZZ=+':pr('YY',1)@pr('XX',-1),'YY=-,XZ=+,ZX=-':pr('YY',-1)@pr('XZ',1),'YY=-,XZ=-,ZX=+':pr('YY',-1)@pr('XZ',-1)}
print(" four outcomes sum to I:",eq(sum(out.values()),np.eye(4)))
for o,E in out.items():
    p={s:round(float((v.conj()@E@v).real),4) for s,v in st.items()}; print(' ',o,p,' excluded:',[s for s,x in p.items() if x==0])
print("== 5. pre |00>, post |++>: weak values")
psi=st['is','is'];phi=st['both','both']
wv=lambda O:np.round((phi.conj()@O@psi)/(phi.conj()@psi),6)
for w in('ZI','IZ','XI','IX','ZZ','XX','ZX','XZ','YY'):print(' ',w,wv(k(w)),end=';')
print()
for s,t in itertools.product((1,-1),repeat=2):print('  projector ZX=%+d,XZ=%+d weak value'%(s,t),wv(pr('ZX',s)@pr('XZ',t)))
# one cell: is any weak value of a stabilizer projector anomalous?
S1=[np.linalg.eigh(s*P[p])[1][:,-1] for p in 'XYZ' for s in(1,-1)]
r=[((b.conj()@((I+s*P[p])/2)@a)/(b.conj()@a)).real for a in S1 for b in S1 if abs(b.conj()@a)>1e-9 for p in 'XYZ' for s in(1,-1)]
print("  one cell: range of Re weak values of word projectors:",round(min(r),6),round(max(r),6))
print("== 6. the turn on signed words: order")
def turn(p,g):U=(np.eye(len(p))+1j*p)/2**.5;return U@g@U.conj().T
g=Z
seq=[]
names=lambda M:next((('+' if eq(M,P[n]) else '-')+n) for n in 'IXYZ' if eq(M,P[n]) or eq(M,-P[n]))
for _ in range(5): seq.append(names(g)); g=turn(X,g)
print("  turn by X on Z:",' -> '.join(seq))
print("== 7. one cell: four hidden states (x,z), y=c*x*z; quarter turn about Z sends x->y,y->-x (up to sense)")
for c in(1,-1):
    for sense in(1,-1):
        bad=0
        for x,z in itertools.product((1,-1),repeat=2):
            y=c*x*z; nx,ny,nz=sense*y,-sense*x,z
            bad+= ny!=c*nx*nz
        print(f"  c={c:+d} sense={sense:+d}: states thrown out of the model: {bad} of 4")
print("  half turns (words themselves) keep the model:",all((-y)==c*(-x)*z for c in(1,-1) for x,z in itertools.product((1,-1),repeat=2) for y in[c*x*z]))
print("== 8. fixed turns are Clifford; a turn switched by a qubit is not")
def isC(U,n):
    W=[''.join(w) for w in itertools.product('IXYZ',repeat=n)];Ms=[k(w) for w in W]
    gens=[''.join('X' if i==j else 'I' for i in range(n)) for j in range(n)]+[''.join('Z' if i==j else 'I' for i in range(n)) for j in range(n)]
    return all(any(eq(U@k(w)@U.conj().T,s*M) for M in Ms for s in(1,-1)) for w in gens)
ws=[''.join(w) for w in itertools.product('IXYZ',repeat=2)][1:]
print("  all 15 two-cell turns Clifford:",all(isC((np.eye(4)+1j*k(w))/2**.5,2) for w in ws))
U=(np.eye(4)+1j*k('XX'))/2**.5; CU=np.block([[np.eye(4),np.zeros((4,4))],[np.zeros((4,4)),U]])
CU1=np.block([[I,0*I],[0*I,(I+1j*X)/2**.5]])
print("  turn by X on one cell, switched by a second cell, Clifford?",isC(CU1,2))
print("  turn by XX on two cells, switched by a third cell, Clifford?",isC(CU,3))
print("  half-strength turn (T gate) Clifford?",isC(np.cos(np.pi/8)*I+1j*np.sin(np.pi/8)*Z,1))
print("== 9. number of pure stabilizer states 2^n prod(2^j+1):",[2**n*int(np.prod([2**j+1 for j in range(1,n+1)])) for n in(1,2,3)])
