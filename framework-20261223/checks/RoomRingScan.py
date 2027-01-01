"""Rings at one place, in a start with room (CHAIN step 350). Alone. Agent-written, Jan 1, 2027.
The start: points on a closed net of side s in three directions, one start thing for each link. A thing means its two ends; two things are other if they have one end in common (run 85). A ring round a link stands at the point that the two ends of the link share (AtPlace.lean). So count the rings at a point b: four things from b to four places, each joined to the next, with one twin on every link.
1. From the exact numbers of things by depth and ends, and the law of step 330: for each depth the depth of the links that give most, and the number of rings at one point. A deep past is taken to be everywhere alike.
2. By lot, side 3 and side 4: things of depth n drawn evenly down to depth 2, links of depth 2 between things of depth 1. Rings at a point, the sum of their signs (all things of depth 1 have size 2, so the squares of four places multiply to plus), and the sums at two points. Worked out: a link has x places, one twin alone with 2 u (1 - u), u = 1 - exp(-x). Both makers are of the depth just before. If the side is even, the points are of two colours like a chess board, and a way with an even number of steps stays on one colour. So a past has rings at every second point only, with twice the places there. The working out takes that in. Fixed seeds."""
import sys, math, numpy as np
from multiprocessing import Pool
def steps(s):
    V=s**3; A=np.zeros((V,V)); ix=lambda x,y,z:(x%s)*s*s+(y%s)*s+z%s
    for x in range(s):
        for y in range(s):
            for z in range(s):
                for d in ((1,0,0),(0,1,0),(0,0,1)): a=ix(x,y,z); b=ix(x+d[0],y+d[1],z+d[2]); A[a,b]=A[b,a]=1
    return V,A
def numbers(A,D=12):
    """for each depth: shares by ends, and the log of the number of things"""
    P=[A/A.sum()]; ln=[math.log(A.sum()/2)]; cum=A.copy(); new=A.copy(); L=0.
    for d in range(1,D):
        q=2*(cum@cum); old=cum-new; q-=2*(old@old); np.fill_diagonal(q,0); q=np.maximum(q,0); ln.append(math.log(q.sum()/2)+2*L); P.append(q/q.sum()); cum=q+(cum*math.exp(-L) if L<300 else 0); new=q.copy(); z=cum.sum(); cum/=z; new/=z; L=2*L+math.log(z)
    return P,ln
def law(s):
    V,A=steps(s); P,ln=numbers(A); out=[]
    for n in range(6,41):
        best=(0,0.)
        for d in range(1,min(n,len(ln)-1)+1):
            if ln[d-1]>600: break
            x=math.exp(min(math.log(2.)*(n-d)-ln[d],6)); q=-2*math.expm1(-x)*math.exp(-x); w=P[d-1][0][1:]*2*math.exp(ln[d-1]); t=np.trace(np.linalg.matrix_power(w[:,None]*(1-np.eye(V-1))*q,4))/8
            if t>best[1]: best=(d,t)
        out.append((n,best[0],float('%.3g'%best[1])))
    return s,V,out
def lot(a):
    s,n,R=a; rng=np.random.default_rng(1000*s+n); V,A=steps(s); E=A.astype(int); X=[A/A.sum()]
    for d in range(n): q=X[-1]@X[-1]; np.fill_diagonal(q,0); q=np.maximum(q,0); X.append(q/q.sum())
    # things of depth 1 at each point b: (b - m - x) made as [b m, m x] or [m x, b m]
    at=[[(x,m,o) for x in range(V) if x!=b for m in range(V) if E[b,m] and E[m,x] for o in (0,1)] for b in range(V)]; no=[{t:i for i,t in enumerate(l)} for l in at]; mids=[[[m for m in range(V) if E[a,m] and E[m,b]] for b in range(V)] for a in range(V)]; rings=[];S=[]
    for _ in range(R):
        p=X[n].ravel(); k=int(rng.choice(V*V,p=p)); a=np.array([k//V]); c=np.array([k%V])
        for d in range(n-1,0,-1):
            w=X[d][a]*X[d][c]; cs=np.cumsum(w,1); b=np.minimum((rng.random(len(a))[:,None]*cs[:,-1:]>=cs).sum(1),V-1); 
            if d==1: break
            a,c=np.stack([a,b],1).ravel(),np.stack([b,c],1).ravel()
        held=[set() for _ in range(V)]; r=rng.random((len(a),4))
        for i in range(len(a)):                                  # a - b - c: the makers are things of depth 1 from b to a and from b to c
            x,y,z=int(a[i]),int(b[i]),int(c[i]); m=mids[y][x]; l=mids[y][z]; held[y].add((no[y][x,m[int(r[i,0]*len(m))],int(2*r[i,1])],no[y][z,l[int(r[i,2]*len(l))],int(2*r[i,3])]))
        row=[]
        for y in range(V):
            T=len(at[y]); Z=np.zeros((T,T))
            for u,v in held[y]: Z[u,v]+=1; Z[v,u]-=1
            f=lambda M:(np.trace(M@M@M@M)-2*((M*M).sum(1)**2).sum()+(M**4).sum())/8; row.append((f(Z),f(np.abs(Z))))
        rings+=[q for _,q in row]; S.append([q for q,_ in row])
    S=np.array(S); T1=np.array([[2.*len(mids[a][b]) if a!=b else 0. for b in range(V)] for a in range(V)]); tot=sum(float(T1[b].sum()**2-(T1[b]**2).sum()) for b in range(V)); h=2-s%2; x=h*2.**(n-2)/tot; q=2*(1-math.exp(-x))*math.exp(-x); w=T1[0][1:]; N=np.trace(np.linalg.matrix_power(w[:,None]*(1-np.eye(V-1))*q,4))/8/h
    o=S-0.; c=(o.sum(1)**2-(o**2).sum(1)).mean()/(V*(V-1)); used=float(((np.array(rings).reshape(R,V)>0).sum(1)).mean())/V; return s,n,R,round(used,2),round(float(np.mean(rings)),1),round(float(N),1),round(math.sqrt((S**2).mean()),2),round(math.sqrt(N),2),round(float(c/(S**2).mean()),3)
if __name__=='__main__':
    with Pool(4) as Po:
        print('1. from the law: (depth, depth of the links, rings at one point)')
        for s,V,o in Po.imap(law,(3,5,7)): print('   side',s,'; points',V,', log 2 of that',round(math.log2(V),1),[x for x in o if x[0]<=40 and x[0]%2==0 or x[2]<3 and x[0]>9],'; first depth from which there is always one or more:',max([x[0] for x in o if x[2]<1])+1)
        print('2. by lot: (side, depth, things, part of the points with rings, rings at one point, worked out, root mean square of the sum of signs, worked out, sums at two points: mean product over mean square)')
        for x in Po.imap(lot,[(3,12,16),(3,13,16),(3,14,12),(3,15,8),(4,14,6),(4,15,6),(4,16,4),(5,15,4),(5,16,3),(5,17,2)]): print('  ',x,flush=True)
