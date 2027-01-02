"""Does counting give the strength? Closed spaces of equal cells (tetrahedra), each way to put them together counted once, that is 1 over its own symmetries (CHAIN step 382). Agent-written, Jan 2, 2027.
Moves: 1 cell to 4 and back, 2 cells to 3 and back. Weight exp(k V), V the number of points; k = 0 is each way once. The number of cells is held near N. Flat would be 5.104 cells round a link. One run for each line, no error bars.
Check: with up to 6 points and 9 cells there are three spaces, with 120, 48 and 72 symmetries, so their shares are as 6 : 15 : 10."""
import math, random, itertools
from multiprocessing import Pool
class Net:
    def __init__(s,seed):
        s.r=random.Random(seed); s.C=[];s.ci={};s.E=[];s.ei={};s.P=[];s.pi={};s.at={};s.F={};s.new=5
        for t in itertools.combinations(range(5),4): s.add(t)
    def put(s,L,I,x): I[x]=len(L); L.append(x)
    def rem(s,L,I,x):
        i=I.pop(x); y=L.pop()
        if y!=x: L[i]=y; I[y]=i
    def parts(s,t): return [(e,s.E,s.ei) for e in itertools.combinations(t,2)]+[(v,s.P,s.pi) for v in t]
    def add(s,t):
        s.put(s.C,s.ci,t)
        for f in itertools.combinations(t,3): s.F.setdefault(f,set()).add(t)
        for x,L,I in s.parts(t):
            if x not in s.at: s.at[x]=set(); s.put(L,I,x)
            s.at[x].add(t)
    def sub(s,t):
        s.rem(s.C,s.ci,t)
        for f in itertools.combinations(t,3):
            s.F[f].discard(t)
            if not s.F[f]: del s.F[f]
        for x,L,I in s.parts(t):
            s.at[x].discard(t)
            if not s.at[x]: del s.at[x]; s.rem(L,I,x)
    def swap(s,out,into):
        for t in sorted(out): s.sub(t)
        for t in into: s.add(tuple(sorted(t)))
    def step(s,w,cap=None):
        r=s.r; m=r.randrange(4); T,V,E=len(s.C),len(s.P),len(s.E)
        if m==0:
            if (cap and V>=cap) or r.random()>=T/(V+1)*w(V+1,T+3)/w(V,T): return
            t=r.choice(s.C); v=s.new; s.new+=1; s.swap([t],[(v,*f) for f in itertools.combinations(t,3)])
        elif m==1:
            v=r.choice(s.P); c=s.at[v]
            if len(c)!=4: return
            t=tuple(sorted(set().union(*c)-{v}))
            if t not in s.ci and r.random()<V/(T-3)*w(V-1,T-3)/w(V,T): s.swap(c,[t])
        elif m==2:
            t=r.choice(s.C); k=r.randrange(4); f=t[:k]+t[k+1:]; two=sorted(s.F[f]); p,q=sorted((set(c)-set(f)).pop() for c in two)
            if (p,q) not in s.at and r.random()<2*T/(E+1)*w(V,T+1)/w(V,T): s.swap(two,[(p,q,*e) for e in itertools.combinations(f,2)])
        else:
            e=r.choice(s.E); c=s.at[e]
            if len(c)!=3: return
            f=tuple(sorted(set().union(*c)-set(e)))
            if f not in s.F and r.random()<E/(2*(T-1))*w(V,T-1)/w(V,T): s.swap(c,[(p,*f) for p in e])
def small():
    n=Net(1); h={5:0,8:0,9:0}; w=lambda V,T:1. if T<=9 else 0.
    for _ in range(400000): n.step(w,6); h[len(n.C)]+=1
    return [round(31*x/400000,1) for x in h.values()]
def big(a):
    k,N,steps,seed=a; n=Net(seed); k3=1.5+.5*k; now=[5,5]; o=[]; full=[]
    def w(V,T): return math.exp(max(-600,min(600,k*(V-now[0])-k3*(T-now[1])-.002*((T-N)**2-(now[1]-N)**2))))
    for i in range(steps):
        now[:]=[len(n.P),len(n.C)]; n.step(w)
        if i<steps//3 and i%2000==0: k3+=.05*max(-1,min(1,(len(n.C)-N)/(.05*N)))*(1 if i<steps//6 else .2)
        if i>=steps//3 and i%200==0:
            T=len(n.C); o.append(6*T/len(n.E))
            if i%20000==0: full.append(max(len(n.at[v]) for v in n.P)/T)
    return k,N,sum(o)/len(o),sum(full)/len(full)
if __name__=='__main__':
    with Pool(4) as p:
        s=p.apply_async(small); R=p.map(big,[(0,1200,3000000,3),(2,1200,3000000,5),(0,600,2000000,6),(2,600,2000000,8),(0,300,1000000,7),(1,300,1000000,8),(2,300,1000000,9)],chunksize=1); print('small spaces: shares seen',s.get(),', from the symmetries [6, 15, 10]')
    print('flat would be %.3f cells round a link'%(2*math.pi/math.acos(1/3)))
    for k,N,x,f in sorted(R): print('   k =',k,', about',N,'cells : %.2f cells round a link'%x,', the fullest point is in %.0f of 100 cells'%(100*f))
