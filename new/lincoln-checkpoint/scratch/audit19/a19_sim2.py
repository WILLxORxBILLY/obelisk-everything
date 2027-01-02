# Independent checks 2. (a) x+y with the whole, ONE hand (a three-phase mind), blind. (b) several pairs, one comparison p with the whole.
import sys, itertools, random
class F:
    def __init__(s, starts, B):              # starts: meanings (ints); B(a,b)
        s.M=list(starts); s.dep=[0]*len(starts); s.mk={}; s.pa=[None]*len(starts); s.B=B; s.L=list(range(len(starts))); s.on=set(s.L); s.W=0
        for m in starts: s.W^=m
    def make(s,a,b):
        t=s.mk.get((a,b))
        if t is None: t=len(s.M); s.mk[(a,b)]=t; s.M.append(s.M[a]^s.M[b]); s.dep.append(1+max(s.dep[a],s.dep[b])); s.pa.append((a,b))
        return t
    def act(s,a,b):
        if not s.B(s.M[a],s.M[b]): return
        t=s.make(a,b)
        if t not in s.on: s.on.add(t); s.L.append(t); s.W^=s.M[t]
    def upto(s,d): return sum(s.dep[t]<=d for t in s.L)
def allowed(starts,B,d):
    lev={}                                     # meaning -> number of things of depth <= d
    for m in starts: lev[m]=lev.get(m,0)+1
    base=dict(lev)
    for _ in range(d):
        new=dict(base)
        for a in lev:
            for b in lev:
                if B(a,b): new[a^b]=new.get(a^b,0)+lev[a]*lev[b]
        lev=new
    return sum(lev.values())
def onehand_xy(N):
    B1=lambda a,b:int(a!=b and a and b); f=F([1,2],B1); e=f.make(0,1); news=lambda:B1(3,f.W)
    ph='A'; hand=e; p=0; r=None
    for n in range(N):
        if p>=len(f.L): return 'fell off at %d'%n, f
        u=f.L[p]
        if r is None:
            r=news()
            if ph=='A': f.act(hand,u)
            elif ph=='B': f.act(0,u)
            else: f.act(1,u)
        else:
            same = news()==r; r=None
            if same:
                if ph!='A': f.act(hand,u); f.act(u,hand)
                p+=1
            else:
                p=0
                if ph=='A': hand=u; ph='B'
                elif ph=='B': hand=u; ph='C'
                else: hand=e; ph='A'
    return 'ran', f
print('allowed up to depth 2, 3:', allowed([1,2],lambda a,b:int(a!=b and a and b),2), allowed([1,2],lambda a,b:int(a!=b and a and b),3))
for N in (3000,30000,300000):
    s,f=onehand_xy(N); print('x+y with the whole, ONE hand, three phases:',s,N,'| depth<=2:',f.upto(2),'/12 depth<=3:',f.upto(3),'/92 | list',len(f.L))
# (b) meanings: bits 2i, 2i+1 for pair i
def Bn(r):
    def B(a,b):
        c=0
        for i in range(r): c^=((a>>2*i)&1)&((b>>2*i+1)&1)^((a>>2*i+1)&1)&((b>>2*i)&1)
        return c
    return B
def blind(starts,B,p,N,ask=None):
    f=F(starts,B); ask=ask if ask is not None else range(len(starts)); hand=0; pl=0; r=None
    for n in range(N):
        if pl>=len(f.L): return 'fell off at %d'%n,f
        u=f.L[pl]; b=B(p,f.W)
        if r is None:
            r=b
            for t in ask: f.act(t,u)
        elif r==b: r=None; f.act(hand,u); f.act(u,hand); pl+=1
        else: r=None; hand=u; pl=0
    return 'ran',f
for r in (1,2,3):
    B=Bn(r); st=[]
    for i in range(r): st+=[1<<2*i,2<<2*i]
    p=sum(1<<2*i for i in range(r))
    for q,name in ((p,'p = sum of all x_i'),(1,'p = x_1 only')):
        s,f=blind(st,B,q,40000); print(r,'separate pairs, blind,',name,':',s,'| depth<=2:',f.upto(2),'/',allowed(st,B,2),'depth<=3:',f.upto(3),'/',allowed(st,B,3))
# several x's and y's: ask with ONE x and ONE y only
B=Bn(1); st=[1,1,2,1,2]
s,f=blind(st,B,1,60000,ask=[0,2]); print('start x,x,y,x,y ; blind, asks with one x and one y:',s,'| depth<=2:',f.upto(2),'/',allowed(st,B,2),'| list',len(f.L))
s,f=blind(st,B,1,60000); print('same start, asks with all five:',s,'| depth<=2:',f.upto(2),'/',allowed(st,B,2))
