"""scratch, step 382: closed spaces of equal cells (tetrahedra), each way to put them together counted once (1 over its own symmetries). Moves 1-4, 4-1, 2-3, 3-2. Weight exp(k V), V the number of points; k = 0 is each way once. The number of cells is held near T."""
import sys, math, random, itertools
from multiprocessing import Pool
class Net:
    def __init__(s,seed): s.r=random.Random(seed); s.C=[];s.ci={};s.E=[];s.ei={};s.at={};s.P=[];s.pi={};s.F={};s.new=5; [s.add(t) for t in itertools.combinations(range(5),4)]
    def put(s,L,I,x): I[x]=len(L); L.append(x)
    def out(s,L,I,x): i=I.pop(x); y=L.pop(); 
    def rem(s,L,I,x):
        i=I.pop(x); y=L.pop()
        if y!=x: L[i]=y; I[y]=i
    def add(s,t):
        s.put(s.C,s.ci,t)
        for f in itertools.combinations(t,3): s.F.setdefault(f,set()).add(t)
        for e in itertools.combinations(t,2):
            if e not in s.at: s.at[e]=set(); s.put(s.E,s.ei,e)
            s.at[e].add(t)
        for v in t:
            if v not in s.at: s.at[v]=set(); s.put(s.P,s.pi,v)
            s.at[v].add(t)
    def sub(s,t):
        s.rem(s.C,s.ci,t)
        for f in itertools.combinations(t,3):
            s.F[f].discard(t)
            if not s.F[f]: del s.F[f]
        for e in itertools.combinations(t,2):
            s.at[e].discard(t)
            if not s.at[e]: del s.at[e]; s.rem(s.E,s.ei,e)
        for v in t:
            s.at[v].discard(t)
            if not s.at[v]: del s.at[v]; s.rem(s.P,s.pi,v)
    def step(s,w,cap=None):
        r=s.r; m=r.randrange(4); T,V,E=len(s.C),len(s.P),len(s.E); so=lambda *x:tuple(sorted(x))
        if m==0:
            if cap and V>=cap: return
            a=T/(V+1)*w(V+1,T+3)/w(V,T)
            if r.random()<a: t=r.choice(s.C); v=s.new; s.new+=1; s.sub(t); [s.add(so(v,*f)) for f in itertools.combinations(t,3)]
        elif m==1:
            v=r.choice(s.P); c=s.at[v]
            if len(c)!=4: return
            t=tuple(sorted(set().union(*c)-{v}))
            if t in s.ci or r.random()>=V/(T-3)*w(V-1,T-3)/w(V,T): return
            for c_ in list(c): s.sub(c_)
            s.add(t)
        elif m==2:
            t=r.choice(s.C); f=tuple(x for i,x in enumerate(t) if i!=(k:=s.r.randrange(4)) ) if False else None; k=r.randrange(4); f=t[:k]+t[k+1:]; two=list(s.F[f]); p,q=[(set(c)-set(f)).pop() for c in two]
            if so(p,q) in s.at or r.random()>=2*T/(E+1)*w(V,T+1)/w(V,T): return
            for c in two: s.sub(c)
            for e in itertools.combinations(f,2): s.add(so(p,q,*e))
        else:
            e=r.choice(s.E); c=s.at[e]
            if len(c)!=3: return
            f=tuple(sorted(set().union(*c)-set(e)))
            if f in s.F or r.random()>=E/(2*(T-1))*w(V,T-1)/w(V,T): return
            for c_ in list(c): s.sub(c_)
            for p in e: s.add(so(p,*f))
def small():
    n=Net(1); h={5:0,8:0,9:0}; w=lambda V,T:1. if T<=9 else 0.
    for _ in range(600000): n.step(w,6); h[len(n.C)]+=1
    return [round(31*x/600000,2) for x in h.values()]
def big(a):
    k,N,steps,seed=a; n=Net(seed); k3=[1.5+.5*k]; d=.002
    w=lambda V,T: math.exp(k*V-k3[0]*T-d*(T-N)**2)
    def w(V,T): return math.exp(max(-600,min(600,k*(V-n0[0])-k3[0]*(T-n0[1])-d*((T-N)**2-(n0[1]-N)**2))))
    n0=[5,5]; o=[]
    for i in range(steps):
        n0[:]=[len(n.P),len(n.C)]; n.step(w)
        if i<steps//3 and i%2000==0: k3[0]+=.05*max(-1,min(1,(len(n.C)-N)/(.05*N)))*(1 if i<steps//6 else .2)
        if i>=steps//3 and i%200==0: T,V,E=len(n.C),len(n.P),len(n.E); assert V+T==E; o.append((6*T/E,T,max(len(n.at[v]) for v in n.P)/T if i%20000==0 else None))
    h=len(o)//2; m=lambda x:sum(x)/len(x); return k,N,round(m([x[0] for x in o]),3),round(m([x[0] for x in o[:h]]),3),round(m([x[0] for x in o[h:]]),3),round(m([x[1] for x in o])),round(m([x[2] for x in o if x[2] is not None]),3)
if __name__=='__main__':
    print('check on 5 and 6 points, 5, 8 and 9 cells: seen',small(),', from the symmetries 1/120 : 1/48 : 1/72 =',[6,15,10],flush=True)
    N,steps=int(sys.argv[1]),int(sys.argv[2]); print('flat would be',round(2*math.pi/math.acos(1/3),4),'; k, cells aimed at, cells round a link (all, first half, second half), cells, share of the cells at the fullest point')
    with Pool(4) as p: [print('  ',x,flush=True) for x in p.imap(big,[(k,N,steps,7+i) for i,k in enumerate((0,1,2,3,3.5,4,4.5,5))])]
