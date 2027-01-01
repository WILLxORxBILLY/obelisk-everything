"""Positive F18 recipe equalities. Leaves are current role numbers."""
from join import *
def turn(M,x,y):return x^y if B(M,x,y) else y
def val(M,V,e,check=False):
    if type(e)==int:return V[e]
    x,y=(val(M,V,i,check) for i in e)
    if check:assert B(M,x,y)
    return turn(M,x,y)
def leaves(e):return {e}if type(e)==int else leaves(e[0])|leaves(e[1])
def paths(M,i):
    P={i:(i,)};q=[i]
    for a in q:
        for j in range(len(M)):
            if bit(M,a,j) and j not in P:P[j]=P[a]+(j,);q.append(j)
    return P
def balanced(p):
    if len(p)==1:return p[0]
    s=len(p)//2
    return balanced(p[:s]),balanced(p[s:])
def tests(G):
    """Line graph tree then one equation per nonedge in each component."""
    R=[]
    for C in comps(G):
        if len(C)<2:continue
        edges=[e for e in pairs(len(G))if e[0]in C and bit(G,*e)]
        for i,j in edges:R.append(('edge',(i,j),(j,i)))
        Q=[edges[0]]
        for e in Q:
            for f in edges:
                if f in Q or not set(f)&set(e):continue
                y,=set(f)&set(e);x,=set(e)-{y};z,=set(f)-{y}
                if bit(G,x,z):R.append(('triangle',((x,y),(z,y)),(x,z)))
                else:R.append(('open',((x,y),z),(x,(y,z))))
                Q.append(f)
        assert len(edges)==len(Q)
        for x,z in combinations(sorted(C),2):
            if not bit(G,x,z):
                p=paths(G,x)[z];y=balanced(p[1:-1])
                R.append(('path',((x,y),z),(x,(y,z))))
    V=[1<<i for i in range(len(G))]
    assert all(val(G,V,a,True)==val(G,V,b,True) for _,a,b in R)
    return R
def failures(M,V,R):return [i for i,(_,x,y) in enumerate(R) if val(M,V,x)!=val(M,V,y)]
def expected(G,M,V):
    H=gram(M,V)
    return all(len({V[i] for i in C})==1 or all(bit(G,i,j)==bit(H,i,j)for i,j in combinations(C,2))for C in comps(G))
def apply(G,i,j):
    V=[1<<k for k in range(len(G))]
    V[j]=turn(G,V[i],V[j])
    return gram(G,V)
def cuts():
    D={}
    for k,G in banks().items():
        R=tests(G)
        F=[('held',G),('collapse',(0,)*len(G))]
        for j,(x,y)in enumerate(pairs(len(G))):
            F.append((str(j),unpack(len(G),pack(G)^(1<<j))))
        V=[1<<i for i in range(len(G))]
        groups=comps(G);live=V.copy()
        for C in groups:
            for i in C:live[i]=V[C[0]]
        assert not failures(G,live,R)
        trial=[]
        for name,H in F:
            f=failures(H,V,R)
            assert bool(f)!=expected(G,H,V)
            trial.append([name,f])
        width=max(len(leaves(a)|leaves(b))for _,a,b in R)
        assert width==max(3,max(len(p) for i in V for p in paths(G,i.bit_length()-1).values()))
        print(k,'equations',len(R),'max roles',width,'single faults detected',sum(bool(f) for _,f in trial[2:]))
        D[k]=dict(eq=R,width=width,trial=trial)
    write('recipes',D)
def exhaustive():
    # Use independent lifts, and also all folds into a single rank-two plane.
    plane=(2,1)
    for n in [2,3,4]:
        mats=[unpack(n,i)for i in range(1<<len(pairs(n)))]
        allV=[1<<i for i in range(n)];total=0
        for G in mats[1:]:
            R=tests(G)
            for M,V in [(H,allV)for H in mats]+[(plane,v)for v in product(range(4),repeat=n)]:
                assert (not failures(M,V,R))==expected(G,M,V)
                total+=1
        print('recipe exhaustive roles',n,'pairs',total)
def one_step():
    # Independent test of the turn stabilizer classification, two layers of prefixes.
    for n in (2,3,4,5):
        N=1<<len(pairs(n));mats=[unpack(n,i) for i in range(N)]
        words=[(i,j)for i in range(n)for j in range(n)if i!=j]
        T=[[pack(apply(G,*p))for p in words]for G in mats]
        E=[sum(1<<i for i,v in enumerate(row) if v!=k) for k,row in enumerate(T)]
        def signature(level):
            a=E.copy();width=len(words)
            for _ in range(level):
                a=[r|sum(a[t]<<(len(words)+i*width) for i,t in enumerate(T[k])) for k,r in enumerate(E)]
                width=len(words)+width*len(words)
            return a
        def allowed(g,h):
            return all(len(C)<=2 or (C in [sorted(v) for v in parts[g]] and all(mats[g][i]==mats[h][i] for i in C))for C in parts[h])
        parts=[[sorted(z)for z in comps(G)]for G in mats]
        # Test each layer in order, skip pairs that already fail.
        remaining=[(g,h)for g in range(N)for h in range(N)if E[g]&E[h]==E[h]]
        true={(g,h)for g in range(N)for h in range(N)if allowed(g,h)}
        sizes=[len(remaining)]
        for d in (1,2):
            S=signature(d);remaining=[(g,h)for g,h in remaining if S[g]&S[h]==S[h]]
            sizes.append(len(remaining))
        assert set(remaining)==true
        print('turn inclusion',n,'pairs',N*N,'passing radii 0/1/2',sizes)
if __name__=='__main__':cuts();exhaustive();one_step()
