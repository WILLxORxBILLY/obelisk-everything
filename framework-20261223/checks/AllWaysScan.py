"""Let all act, in every way (CHAIN step 474). Agent-written, Jan 2, 2027. Proofs: AllWays.lean. Words with signs and whole numbers only, but for the last line.
1. A round is every way in which each start thing acts at most once. Two ways are one way if they differ only by silent acts that change places. Each way counts once, with its sign. All 142 linked starts of 2 to 6 things, up to names. Is the round a turn: is the sum times what undoes it a number? And is it so just where there is no even ring (four, six or more things, each other to just two of them)?
2. What is left when opposite ways are out: only ways in which just silent things act?
3. No rounds: each thing acts as often as it likes. All ways of 0, 1, 2 and up to 7 acts, times the round of 1 with every sign turned. Is only the 1 left, up to that length? Then all ways of every length, with long ways fading, are the round again, over its number.
4. Two who share a start (PortAskingScan). On B's side there are two things that are other, on B and one more pair. They act by themselves, in every way, round after round, and nobody picks. A asks x or z, B any word, before or after any round. The most three agreements less the fourth come to.
5. E6 by itself: does it come back?"""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from fractions import Fraction
import AskingSides as S, OneMotionScan as O, PortAskingScan as V
bits=lambda adj: [sum(1<<u for u in l) for l in adj]
def prod(A,p,q):
    r={}
    for x,k in p.items():
        for y,l in q.items(): z,s=O.mul(A,(x,1),(y,1)); r[z]=r.get(z,0)+k*l*s
    return {x:k for x,k in r.items() if k}
undo=lambda A,p: {x:k*O.mul(A,(x,1),(x,1))[1] for x,k in p.items()}
def ways(adj):
    n=len(adj); A=bits(adj); U={}; count=0
    for m in range(1<<n):
        T=[i for i in range(n) if m>>i&1]; seen=set()
        for o in itertools.permutations(T):
            key=frozenset((o[i],o[j]) for i in range(len(o)) for j in range(i+1,len(o)) if o[j] in adj[o[i]])
            if key in seen: continue
            seen.add(key); count+=1; w=(0,1)
            for v in o: w=O.mul(A,(1<<v,1),w)
            U[w[0]]=U.get(w[0],0)+w[1]
    return A,{x:k for x,k in U.items() if k},count
def quiet(adj): # only silent things act
    n=len(adj); A=bits(adj); U={}
    for m in range(1<<n):
        if all(not(A[i]&m) for i in range(n) if m>>i&1):
            w=(0,1)
            for i in range(n):
                if m>>i&1: w=O.mul(A,(1<<i,1),w)
            U[w[0]]=w[1]
    return U
def even_ring(adj):
    n=len(adj)
    for k in range(4,n+1,2):
        for c in itertools.combinations(range(n),k):
            if all(len(set(adj[v])&set(c))==2 for v in c):
                s={c[0]}; t=[c[0]]
                while t:
                    for u in adj[t.pop()]:
                        if u in c and u not in s: s.add(u); t.append(u)
                if len(s)==k: return True
    return False
def lengths(adj,top): # all ways by number of acts: a way is known by its first layer of silent things, then the next, each thing of a layer held back by one of the layer before
    A=bits(adj); n=len(adj); lay=[m for m in range(1,1<<n) if all(not(A[i]&m) for i in range(n) if m>>i&1)]; near=lambda i,m: m>>i&1 or A[i]&m
    def word(m):
        w=(0,1)
        for i in range(n):
            if m>>i&1: w=O.mul(A,(1<<i,1),w)
        return w
    L=[{} for _ in range(top+1)]; L[0]={0:1}; now={}
    for m in lay:
        k=bin(m).count('1')
        if k<=top: now[(m,k)]={word(m)[0]:word(m)[1]}
    while now:
        nx={}
        for (m,k),p in now.items():
            for x,c in p.items(): L[k][x]=L[k].get(x,0)+c
            for q in lay:
                k2=k+bin(q).count('1')
                if k2<=top and all(near(i,m) for i in range(n) if q>>i&1):
                    d=nx.setdefault((q,k2),{}); w=word(q)
                    for x,c in p.items(): z,s=O.mul(A,w,(x,c)); d[z]=d.get(z,0)+s
        now=nx
    return A,[{x:c for x,c in p.items() if c} for p in L]
if __name__=='__main__':
    L=[a for n in range(2,7) for a in S.linked(n)]; t=dict(starts=len(L),even=0,turn=0,turn_even=0,quiet=0)
    for a in L:
        A,U,c=ways(a); h=even_ring(a); u=set(prod(A,U,undo(A,U)))<={0}; t['even']+=h; t['turn']+=u and not h; t['turn_even']+=u and h; t['quiet']+=(U==quiet(a)) and not h
    print('linked starts',t['starts'],'; with an even ring',t['even'],', of these a turn',t['turn_even'],'; without one',t['starts']-t['even'],', of these a turn',t['turn'],', and only silent ways left',t['quiet'])
    for nm,a in (('row of 2',O.arm(1)),('row of 3',O.arm(2)),('five each two other',[[j for j in range(5) if j!=i] for i in range(5)]),('ring of 5',O.ring(5)),('ring of 4',O.ring(4)),('E6',O.arm(1,2,2)),('E7',O.arm(1,2,3))):
        A,U,c=ways(a); P=prod(A,U,undo(A,U)); print(nm,': ways',c,', left',len(U),', times what undoes it',P[0] if set(P)<={0} else 'no number')
    good=0; T=[a for a in L if len(a)<=5]
    for a in T:
        A,W=lengths(a,7); Q=quiet(a); R=[{x:k*(-1)**bin(x).count('1') for x,k in Q.items() if bin(x).count('1')==d} for d in range(8)]; ok=True
        for l in range(1,8):
            s={}
            for d in range(l+1):
                for x,k in prod(A,R[d],W[l-d]).items(): s[x]=s.get(x,0)+k
            ok&=not any(s.values())
        good+=ok
    print('no rounds, every way of up to 7 acts : starts of 2 to 5 things',len(T),'; only the 1 is left in',good)
    letters={'I':V.I,'X':V.X,'Z':V.Z,'J':V.J}; on=lambda t: V.word(B=letters[t[0]],Rb=letters[t[1]]); act=[(a,b) for a in 'IXZJ' for b in 'IXZJ' if (a=='J')^(b=='J')]; read=[(a,b) for a in 'IXZJ' for b in 'IXZJ' if (a,b)!=('I','I') and (a=='J')==(b=='J')]
    f0=V.start(); xz=[V.word(A=V.X),V.word(A=V.Z)]; silent=lambda a,b: (sum((x in 'XJ')*(y in 'ZJ')+(x in 'ZJ')*(y in 'XJ') for x,y in zip(a,b))&1)==0
    def seen(f): N=V.dot(f,f); return {tuple(Fraction(V.dot(f,V.do(a,V.do(on(r),f))),N) for a in xz) for r in read}
    top=lambda X: max(abs(p[0]+c*q[0])+abs(p[1]-c*q[1]) for p in X for q in X for c in (1,-1)); best=[]
    for u,v in itertools.combinations(act,2):
        if not silent(u,v):
            f=f0; X=seen(f); m=[]
            for _ in range(4): f=f+V.do(on(u),f)+V.do(on(v),f); X|=seen(f); m.append(top(X))       # u v and v u are out against each other
            best.append(m)
    print('two things that are other, by themselves : pairs',len(best),'; past 2 after one round',sum(m[0]>2 for m in best),'; the most after 1, 2, 3, 4 rounds',[str(max(m[k] for m in best)) for k in range(4)])
    adj=O.arm(1,2,2); P=[np.eye(2),np.array([[0,1],[1,0.]]),np.diag([1.,-1])]; w=[]
    for i in range(6):
        q=np.eye(1)
        for j in range(6): q=np.kron(q,P[1] if j==i else P[2] if j<i and j in adj[i] else P[0])
        w.append(1j*q)
    A=bits(adj); U=np.zeros((64,64),complex)
    for s in range(64):
        if all(not(A[i]&s) for i in range(6) if s>>i&1):
            M=np.eye(64,dtype=complex)
            for i in range(6):
                if s>>i&1: M=w[i]@M
            U+=M
    a=np.angle(np.linalg.eigvals(U/np.sqrt(22))); d=min(abs(np.exp(1j*a*k)*np.exp(-1j*a[0]*k)-1).max() for k in range(1,100001)); print('E6 by itself, nearest that it comes back in 100,000 rounds %.3f'%d)
