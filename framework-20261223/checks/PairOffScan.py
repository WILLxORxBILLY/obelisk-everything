"""A mass without a second sheet: points that pair off (CHAIN step 542). Agent-written, Jan 2, 2027. Proof: PairOff.lean.
The net of step 490 with the signs that win. In the last direction links count 1 + m and 1 - m by turns, in the pattern (-1)^(sum of all three numbers of a point): each point is nearer to one of its next points.
1. Closed nets: has each wave E^2 = the sum of 4 sin^2 k, and 4 m^2 cos^2 k of the last direction?
2. All ways to add to the steps something that stays in a cell of eight points, takes each point to one other, and is other to all three steps. How many, and which points does it join?
3. With such a mass: how many numbers has a change of names that passes steps and mass, how many of them turns, and so how many alike (step 534)? Beside it the mass of step 502, on a second sheet.
4. Such masses in all three directions at once: are they other to each other, so that their squares add?
5. If what links count were open: has the net that pairs off more ways than the even one, with the same sum of what links count, and with the same sum of squares?"""
import itertools, math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from WhyTwoScan import steps, space, turns # also WhyThreeScan, by way of it
def net(L,m,d0=2): # closed, all the way round turns the sign. Links in direction d0 count 1 + m and 1 - m by turns
    P=list(itertools.product(*map(range,L))); at={p:i for i,p in enumerate(P)}; A=np.zeros((len(P),)*2)
    for p in P:
        for d in range(3):
            s=(-1)**sum(p[:d])*(-1 if p[d]==L[d]-1 else 1); g=1+m*pattern(d,p) if d==d0 or d0 is None else 1; i,j=at[p],at[p[:d]+((p[d]+1)%L[d],)+p[d+1:]]; A[i,j]+=s*g; A[j,i]-=s*g
    return A
def pattern(d,p): return (-1)**sum(p[d:])
# In direction d the pattern goes by the directions from d on. For the last one that is its own number alone: x3 even or odd. With the sign of the step this is the sign of all three numbers, as in PairOff.lean
if __name__=='__main__':
    for L in ((4,4,4),(4,6,4)):
        for m in (.1,.5):
            E=np.sort(np.abs(np.linalg.eigvalsh(1j*net(L,m)))); w=np.sort([math.sqrt(4*sum(math.sin(x)**2 for x in k)+4*m*m*math.cos(k[2])**2) for k in itertools.product(*[[(j+.5)*2*math.pi/n for j in range(n)] for n in L])]); print('1.',L,', m =',m,': every wave has E^2 = p^2 + 4 m^2 cos^2',bool(abs(E-w).max()<1e-10))
    C,G=steps(3); found=[]
    for delta in C[1:]:
        for a in C:
            M=np.zeros((8,8))
            for i,c in enumerate(C): M[i,C.index(tuple(x^y for x,y in zip(c,delta)))]=(-1)**sum(x*y for x,y in zip(a,c))
            if all(np.allclose(M@g,-g@M) for g in G): found.append((delta,a,'kept in the net' if (M==-M.T).all() else 'own mirror, so no link',M))
    print('2. (goes along which directions, sign by which numbers, can it be made of links)',[x[:3] for x in found])
    mass=[x[3] for x in found if x[2]=='kept in the net']; one=next(x[3] for x in found if x[0]==(0,0,1)); B=space(G+[one]); J=np.array([[0,1],[-1,0.]]); two=[np.kron(np.diag([1,-1]),g) for g in G]+[np.kron(J,np.eye(8))]; B2=space(two)
    print('3. (points till it comes again, numbers of a change of names, of these turns, alike with a mass) : points that pair off',(8,len(B),turns(B),8//4),'; a second sheet',(16,len(B2),turns(B2),16//4))
    near=[next(x[3] for x in found if x[0]==e) for e in ((1,0,0),(0,1,0),(0,0,1))]; print('4. masses in the three directions are each two other',all(np.allclose(a@b,-b@a) for a,b in itertools.combinations(near,2)),'; together',len(mass),'kinds of mass')
    log=lambda A: np.linalg.slogdet(np.eye(len(A))+A)[1]; L=(6,6,6); e=log(net(L,0)); out=[]
    for m in (.1,.3,.6,1): same=log(net(L,m))-e; A=net(L,m); q=A.copy(); idx=[(i,j) for i,j in zip(*np.nonzero(A))]; P=list(itertools.product(range(6),repeat=3)); f=1/math.sqrt(1+m*m); D=np.array([[f if P[i][:2]==P[j][:2] else 1 for j in range(len(P))] for i in range(len(P))]); out.append((m,round(float(same),2),round(float(log(A*D)-e),2)))
    print('5. (m, logarithm of the ways less that of the even net: same sum, same sum of squares)',out)
