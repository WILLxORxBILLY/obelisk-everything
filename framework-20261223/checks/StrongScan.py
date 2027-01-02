"""One order beyond weak fields: which laws are left? (CHAIN step 370.) Needs NewtonScan.py beside it. Agent-written, Jan 2, 2027.
The net of step 366: the grid of whole numbers in d directions, each cell cut along its long diagonal. A law comes from a sum W over the cells, each part a function of the squares of the links of its cell, the same at each place. u: changes of the squares. W = L u u / 2 + Q u u u / 6, with weights L for pairs and Q for triples of links in one cell.
Asked: each flat placement is at rest. Put the points anywhere in flat space with the metric g. Moved by w (lower index), the square of link b changes by 2 b.Dw + Dw G Dw, exactly, with G the inverse of g and Dw the difference of w at the two ends. So: order 1, L (2 b.Dw) = 0, which is step 366; order 2, L (Dw G Dw) + Q (2 b.Dw)(2 c.Dw) / 2 = 0, for all moves. G has whole numbers, so the conditions have.
1. How many solutions, and how many of them have a law L of first order? For several g: all alike, skewed, one sign turned, two signs turned.
2. The L that is left: which metric S has it (step 366), against g?
3. The solutions with no L: how do they go for long waves, and what becomes of them if the net is turned over, x to -x?
4. Regge's law to this order, area times gap, from angles and areas of a skewed net: is it among the solutions?
5. The count again in whole numbers modulo a prime, from many random sums of the conditions: there can not be more solutions than that. For three directions here; for four it takes a minute and a half and is run by itself: python3 StrongScan.py exact. Its output is StrongScan-exact.log.
(In 4 the derivatives are taken by small steps; the miss goes down with the square of the step, from 1e-2 to 1e-7.)"""
import os, sys, itertools, math
for v in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS'): os.environ.setdefault(v,'1')          # four runs at once, one thread each: the same sums everywhere, and faster (found by the Maldacena session)
import numpy as np
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import NewtonScan as NS
sub=lambda x,y:tuple(a-b for a,b in zip(x,y)); add=lambda x,y:tuple(a+b for a,b in zip(x,y))
def key(*q): return min(tuple(sorted((k,sub(o,r)) for k,o in q)) for _,r in q)
def conditions(d,G):
    V=[v for v in itertools.product((0,1),repeat=d) if any(v)]; E={v:i for i,v in enumerate(V)}; cells=[]; o=(0,)*d
    for p in itertools.permutations(range(d)):
        v=[o]
        for k in p: w=list(v[-1]); w[k]+=1; v.append(tuple(w))
        cells.append([(E[sub(v[j],v[i])],v[i]) for i,j in itertools.combinations(range(d+1),2)])
    L={k:i for i,k in enumerate(sorted({key(x,y) for c in cells for x in c for y in c}))}; n=len(L); Q={}; rows={}; near=[{tuple((k,sub(q,r)) for k,q in c) for c in cells for b,r in c if b==a} for a in range(len(V))]
    def put(r,j,x): q=rows.setdefault(r,{}); q[j]=q.get(j,0)+x
    for a in range(len(V)):
        for b,ob in {x for c in near[a] for x in c}:
            j=L[key((a,o),(b,ob))]; ends=((add(ob,V[b]),1),(ob,-1))
            for p,s in ends:
                for i in range(d):
                    if V[b][i]: put(('1',a,p,i),j,s)
                for q,t in ends:
                    for i in range(d):
                        for k in range(d):
                            if G[i][k]: put(('2',a)+tuple(sorted(((p,i),(q,k)))),j,s*t*int(G[i][k]))
        for (b,ob),(c,oc) in {(x,y) for c in near[a] for x in c for y in c}:
            j=n+Q.setdefault(key((a,o),(b,ob),(c,oc)),len(Q))
            for (p,s),(q,t) in itertools.product(((add(ob,V[b]),1),(ob,-1)),((add(oc,V[c]),1),(oc,-1))):
                for i in range(d):
                    if V[b][i]:
                        for k in range(d):
                            if V[c][k]: put(('2',a)+tuple(sorted(((p,i),(q,k)))),j,2*s*t)
    return V,cells,L,Q,list(rows.values())
def solve(d,G):
    V,cells,L,Q,rows=conditions(d,G); n=len(L); m=n+len(Q); M=np.zeros((m,m))
    for r in rows: j=np.fromiter(r,int); x=np.fromiter(r.values(),float); M[np.ix_(j,j)]+=np.outer(x,x)
    e,U=np.linalg.eigh(M); z=int((e<1e-11*e[-1]).sum()); return V,cells,L,Q,U[:,:z],float(e[z]/e[-1])
def metric(V,L,law):
    d=4; SP=[(i,j) for i in range(d) for j in range(i,d)]; eps=np.zeros((4,)*4); rng=np.random.default_rng(1); F=[];W=[]
    for p in itertools.permutations(range(4)): eps[p]=round(np.linalg.det(np.eye(4)[list(p)]))
    for _ in range(40):
        k=rng.normal(size=4); k*=1e-3/np.linalg.norm(k); h=rng.normal(size=(4,4)); h=h+h.T; z=np.array([np.array(v)@h@np.array(v)*np.exp(.5j*np.dot(k,v)) for v in V])
        W.append(sum((1 if x==y else 2)*law[i]*(np.conj(z[x[0]])*z[y[0]]*np.exp(1j*np.dot(k,sub(y[1],x[1])))).real for (x,y),i in L.items())/1e-6); T=np.einsum('acmp,bdnq,a,b,cd,mn->pq',eps,eps,k,k,h,h,optimize=True)/1e-6; F.append([T[i,j]+(T[j,i] if i!=j else 0) for i,j in SP])
    x=np.linalg.lstsq(np.array(F),np.array(W),rcond=None)[0]; S=np.zeros((4,4))
    for (i,j),y in zip(SP,x): S[i,j]=S[j,i]=y
    return S
def powers(V,L,Q,c):
    rng=np.random.default_rng(2); hs=[(lambda m:m+m.T)(rng.normal(size=(4,4))) for _ in range(3)]; a,b=rng.normal(size=4),rng.normal(size=4); ks=[a,b,-a-b]; o=[]
    for t in (.1,.05):
        Z=[[np.array(v)@h@np.array(v)*np.exp(.5j*t*np.dot(k,v)) for v in V] for h,k in zip(hs,ks)]; f=[[[] for _ in range(3)] for _ in range(1)]
        o.append(abs(sum(c[len(L)+i]*Z[0][p[0][0]]*Z[1][p[1][0]]*Z[2][p[2][0]]*np.exp(1j*t*(np.dot(ks[0],p[0][1])+np.dot(ks[1],p[1][1])+np.dot(ks[2],p[2][1]))) for q,i in Q.items() for p in set(itertools.permutations(q)))))
    return round(float(np.log2(o[0]/o[1])),1)
def one(a):
    name,d,G=a; V,cells,L,Q,N,gap=solve(d,G); n=len(L); u,s,w=np.linalg.svd(N[:n]); k=int((s>1e-6).sum()); law=N@w[0]; rest=N@w[k:].T; out=[('1.',name,'; weights for pairs',n,'for triples',len(Q),'; solutions',N.shape[1],', with a law of first order',k,'; next eigenvalue over the largest %.0e'%gap)]
    turn=lambda q:key(*((b,tuple(-x-y for x,y in zip(r,V[b]))) for b,r in q)); T=np.zeros(n+len(Q),int); T[:n]=[L[turn(q)] for q in L]; T[n:]=[n+Q[turn(q)] for q in Q]
    if d==4: g=np.linalg.inv(np.array(G,float)); S=metric(V,L,law[:n]/np.linalg.norm(law[:n])); c=(S*g).sum()/(g*g).sum(); out.append(('2.  the metric of the law is that of the lengths times a number, to 1e-5:',bool(abs(S-c*g).max()<1e-5*abs(S).max())))
    P=np.linalg.matrix_rank((N+N[T])/2,tol=1e-7); out.append(('3.  solutions that stay the same if the net is turned over',int(P))+(('; powers of k for long waves: the law',powers(V,L,Q,law+law[T]),', the others',[powers(V,L,Q,rest[:,i]) for i in range(rest.shape[1])],'; the others change their sign when turned over, to 1e-7:',bool(abs(rest+rest[T]).max()<1e-7)) if rest.shape[1] and name.startswith('four, skewed') else ()))
    if name.startswith('four, skewed'):
        B=np.linalg.cholesky(np.linalg.inv(np.array(G,float))); c=np.zeros(n+len(Q)); X=lambda s:np.sqrt(s)
        def force(s,th0):
            th,ar=NS.parts(np.sqrt(s)); f=np.zeros(10)
            for t,(x,y,z) in enumerate(NS.hi):
                i,j,k=[NS.pr.index(p) for p in ((x,y),(x,z),(y,z))]; a,b,e=s[i],s[j],s[k]; A=ar[t]; q=th[t]-th0[t]; f[i]+=q*(b+e-a)/(16*A); f[j]+=q*(a+e-b)/(16*A); f[k]+=q*(a+b-e)/(16*A)
            return f
        for cell in cells:
            s=np.array([(np.array(V[b])@B)@(np.array(V[b])@B) for b,_ in cell]); th0=NS.parts(np.sqrt(s))[0]; h=2e-4; I=np.eye(10)*h; f0=force(s,th0); f1=[(force(s+I[i],th0),force(s-I[i],th0)) for i in range(10)]
            for i in range(10):
                D1=(f1[i][0]-f1[i][1])/(2*h); E2=(force(s+2*I[i],th0)-force(s-2*I[i],th0))/(4*h); D1=(4*D1-E2)/3
                for a in range(10): c[L[key(cell[a],cell[i])]]+=D1[a]*(1. if a==i else .5)
                for j in range(i,10):
                    z=(force(s+I[i]+I[j],th0)-force(s+I[i]-I[j],th0)-force(s-I[i]+I[j],th0)+force(s-I[i]-I[j],th0))/(4*h*h)
                    for a in range(10): q=Q[key(cell[a],cell[i],cell[j])]; m=len(set((a,i,j))); mult={1:1,2:3,3:6}[m]; c[n+q]+=z[a]*(1 if i==j else 2)/mult
        y=np.linalg.lstsq(N,c,rcond=None)[0]; out.append(('4.  Regge to this order is among the solutions, miss below 1e-5:',bool(np.linalg.norm(N@y-c)<1e-5*np.linalg.norm(c))))
    return out
def exact(a):
    name,d,G=a; V,cells,L,Q,rows=conditions(d,G); m=len(L)+len(Q); p=32749; rng=np.random.default_rng(7); C=np.zeros((m,m+20),np.int64)
    for r in rows:
        z=rng.integers(0,p,m+20)
        for j,x in r.items(): C[j]+=z*(x%p)
    C%=p; A=C.T.astype(np.int64).copy(); rk=0
    for col in range(m):
        k=np.nonzero(A[rk:,col])[0]
        if len(k)==0: continue
        k=rk+k[0]; A[[rk,k]]=A[[k,rk]]; A[rk,col:]=A[rk,col:]*pow(int(A[rk,col]),-1,p)%p; f=A[rk+1:,col].copy(); z=np.nonzero(f)[0]; A[rk+1+z,col:]=(A[rk+1+z,col:]-f[z,None]*A[rk,col:])%p; rk+=1
        if rk==len(A): break
    return '5.  whole numbers modulo a prime,',name,': solutions',m-rk
SK=[[3,1,0,1],[1,2,1,0],[0,1,4,1],[1,0,1,5]]; ONE=[[3,1,0,1],[1,2,1,0],[0,1,4,1],[1,0,1,-5]]; TWO=[[3,1,0,1],[1,2,1,0],[0,1,-4,1],[1,0,1,-5]]; I=lambda d:np.eye(d,dtype=int).tolist()
if __name__=='__main__':
    with Pool(4) as P:
        if sys.argv[1:]==['exact']: print(*exact(('four, one sign turned',4,ONE)))
        else:
            e=P.apply_async(exact,(('three, skewed',3,[[3,1,0],[1,2,1],[0,1,4]]),))
            for o in P.imap(one,[('three, alike',3,I(3)),('three, skewed',3,[[3,1,0],[1,2,1],[0,1,4]]),('four, alike',4,I(4)),('four, skewed',4,SK),('four, one sign turned',4,ONE),('four, two signs turned',4,TWO)]):
                for x in o: print(*x)
            print(*e.get())
