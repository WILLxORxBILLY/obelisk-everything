"""Light and things in one run (CHAIN step 594). Agent-written, Jan 2, 2027. It tests the reading of step 590.
The light of one angle with a count k on each link, as in steps 586 and 590, and things on the points of the same closed net: one number with an i at each point, steps of 1/2 with the signs of a winning ring, a mass M, and a minus once round each direction. The full table of the things is used in each step, so nothing is left out of what they do to light. In four directions the net comes again after 16 points, which is four alike with four numbers each. Two alike, as in step 578, are the square root of their weight.
Lots: light gets a push drawn by lot, goes on by its cost and that of the things for a while, and the new state is taken or not by its weight. That is a way to count and says nothing about time.
For each k with no things, with two alike and with four alike: the mean of one square, and what one link more costs at 2 links. Where light is held the mean is low and the cost high. Between k = 1 and 1.02 with no things it changes at once (step 590).
The lots are fixed, but a processor of another kind may round otherwise and then draw others. The numbers then differ by about what is given as stray."""
import math, sys
from multiprocessing import Pool
import numpy as np
class Net:
    def __init__(s,L,M):
        s.L=L; s.M=M; X=np.indices((L,)*4); s.V=L**4; par=(X.sum(0)%2).ravel(); ix=np.arange(s.V).reshape((L,)*4); no=np.empty(s.V,int)
        for q in (0,1): w=np.where(par==q)[0]; no[w]=np.arange(len(w))
        s.up=np.array([np.roll(ix,-1,d).ravel() for d in range(4)]); s.dn=np.array([np.roll(ix,1,d).ravel() for d in range(4)])
        s.sg=np.array([((-1.)**X[:d].sum(0)*np.where(X[d]==L-1,-1,1)).ravel() for d in range(4)]); even=par==0; s.e=even; s.row=np.array([np.where(even,no,no[s.up[d]]) for d in range(4)]); s.col=np.array([np.where(even,no[s.up[d]],no) for d in range(4)])
    def table(s,A):
        v=.5*s.sg*np.where(s.e,1,-1)*np.exp(1j*A*np.where(s.e,1,-1)); B=np.zeros((s.V//2,)*2,complex); np.add.at(B,(s.row.ravel(),s.col.ravel()),v.ravel()); return v,B
    def cost(s,A): v,B=s.table(A); return -2*np.log(np.diag(np.linalg.cholesky(s.M**2*np.eye(s.V//2)+B@B.conj().T)).real).sum()
    def pull(s,A): v,B=s.table(A); C=np.linalg.solve(s.M**2*np.eye(s.V//2)+B@B.conj().T,B).conj().T; return -2*(1j*np.where(s.e,1,-1)*v*C[s.col,s.row]).real
    def sq(s,A,d,e): return A[d]+A[e][s.up[d]]-A[d][s.up[e]]-A[e]
    def light(s,A,k): return -k*sum(np.cos(s.sq(A,d,e)).sum() for d in range(4) for e in range(d))
    def turn(s,A,k):
        F=np.zeros_like(A)
        for d in range(4):
            for e in range(4):
                if d!=e: x=np.sin(s.sq(A,d,e)); F[d]+=k*(x-x[s.dn[e]])
        return F
    def frames(s,A):
        W={}; line=[[A[d]] for d in range(4)]; go=[s.up[d] for d in range(4)]; far=[[go[d]] for d in range(4)]
        for d in range(4): line[d].append(A[d]+A[d][go[d]]); far[d].append(go[d][go[d]])
        for R,T in ((1,1),(1,2),(2,2)): W[R,T]=np.mean([np.cos(line[d][R-1]+line[e][T-1][far[d][R-1]]-line[d][R-1][far[e][T-1]]-line[e][T-1]).mean() for d in range(4) for e in range(4) if d!=e])
        return W
def run(x):
    L,M,k,alike,N,seed=x; n=Net(L,M); p=alike/4; rng=np.random.default_rng(seed); A=np.zeros((4,n.V)); S=lambda A: n.light(A,k)+(p*n.cost(A) if p else 0); s=S(A); rows=[]; took=0; big,small=4,5; h=1/big
    for t in range(N):
        P=rng.normal(size=A.shape); B=A.copy(); E=(P**2).sum()/2+s; Q=P.copy()
        if p: Q-=h/2*p*n.pull(B)
        for i in range(big):
            for j in range(small): Q-=h/small/2*n.turn(B,k); B+=h/small*Q; Q-=h/small/2*n.turn(B,k)
            if p: Q-=h*(1 if i<big-1 else .5)*p*n.pull(B)
        z=S(B)
        if rng.random()<math.exp(min(0,E-(Q**2).sum()/2-z)): A,s=B,z; took+=1
        if t>=N//5: rows.append(n.frames(A))
    f=lambda r: (np.mean([w[1,1] for w in r]),-math.log(np.mean([w[2,2] for w in r])*np.mean([w[1,1] for w in r])/np.mean([w[1,2] for w in r])**2)); m=len(rows)//10; J=np.array([f(rows[:i*m]+rows[(i+1)*m:]) for i in range(10)]); return f(rows),np.sqrt(9*J.var(0)),took/N
if __name__=='__main__':
    L,N=(int(a) for a in sys.argv[1:3]) if len(sys.argv)>2 else (4,400); ks=(.85,.9,.95,1.,1.05); J=[(L,.1,k,a,N,60+10*i+a) for i,k in enumerate(ks) for a in (4,2,0)]
    n=Net(4,.1); rng=np.random.default_rng(1); A=rng.normal(size=(4,256)); D=rng.normal(size=(4,256)); e=1e-4; print('the pull of the things and of light is the change of their cost :',bool(abs((n.cost(A+e*D)-n.cost(A-e*D))/(2*e)-(n.pull(A)*D).sum())<1e-5 and abs((n.light(A+e*D,1)-n.light(A-e*D,1))/(2*e)-(n.turn(A,1)*D).sum())<1e-5))
    with Pool(4) as p: R=dict(zip([(j[2],j[3]) for j in J],p.map(run,J,chunksize=1)))
    print('net of',L,'places in each of four directions, mass 0.1,',N,'rounds of lots')
    for k in ks: print('k =',k,':',' ; '.join('%s alike: mean of one square %.3f (%.3f), one link more costs %.3f (%.3f), taken %.2f'%(a or 'no',R[k,a][0][0],R[k,a][1][0],R[k,a][0][1],R[k,a][1][1],R[k,a][2]) for a in (0,2,4)))
