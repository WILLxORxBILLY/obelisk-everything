# Auditor's own run of D6 (item by item), with a check that unused pairs exist at every act.
# usage: d6.py ; families: pair (3), ten, parts (two silent triangles + one silent item)
import sys, math, random
from collections import Counter
def chain(n): return lambda u,v:sum((u>>i&1)&(v>>j&1) for i in range(n) for j in range(n) if abs(i-j)==1)&1
def split(u,v):  # two planes that compare silently, bits (0,1) and (2,3); bit 4 silent to all
    f=lambda a,b:((a&1)&(b>>1&1))^((a>>1&1)&(b&1))
    return f(u&3,v&3)^f(u>>2&3,v>>2&3)
def reach(st,B):
    S=set(st)
    while True:
        n={u^v for u in S for v in S if B(u,v)}-S
        if not n: return sorted(S)
        S|=n
class World:
    def __init__(s,start,B):
        s.B=B; s.S=reach(start,B); s.items=[]; s.of={w:[] for w in s.S}; s.done=set(); s.x=Counter(); s.made=Counter()
        for m in start: s.add(m)
        s.k=s.j=s.side=0; s.r=random.Random(1)
        s.P={w:[(u,w^u) for u in s.S if B(u,w)] for w in s.S}
    def add(s,m): s.of[m].append(len(s.items)); s.items.append(m); s.x[m]+=1
    def act(s,i,j):
        assert s.B(s.items[i],s.items[j]) and (i,j) not in s.done and i<len(s.items) and j<len(s.items)
        s.done.add((i,j)); m=s.items[i]^s.items[j]; s.made[m]+=1; s.add(m)
    def oldest(s):                       # the pair that has waited longest: by the later of its two items
        while True:
            while s.k<len(s.items):
                while s.j<=s.k:
                    a,b=(s.j,s.k) if s.side==0 else (s.k,s.j)
                    s.side^=1
                    if s.side==0: s.j+=1
                    if s.B(s.items[a],s.items[b]) and (a,b) not in s.done: s.act(a,b); return True
                s.k+=1; s.j=0; s.side=0
            return False
    def unused(s,w): return sum(s.x[u]*s.x[v] for u,v in s.P[w])-s.made[w]
    def make(s,w):                       # any unused pair that makes w: random tries, then a full scan
        T=[(u,v) for u,v in s.P[w] if s.of[u] and s.of[v]]
        for _ in range(60):
            u,v=s.r.choices(T,[s.x[u]*s.x[v] for u,v in T])[0]; a,b=s.r.choice(s.of[u]),s.r.choice(s.of[v])
            if (a,b) not in s.done: s.act(a,b); return True
        for u,v in T:
            for a in s.of[u]:
                for b in s.of[v]:
                    if (a,b) not in s.done: s.act(a,b); return True
        return False
def level(W,live):                       # auditor's phase 1: raise the least meaning until all live ones are equal and present
    while True:
        if all(W.x[w]>0 for w in live):
            m=max(W.x[w] for w in live)
            while True:
                w=min(live,key=lambda s:W.x[s])
                if W.x[w]==m: return
                assert W.unused(w)>0; assert W.make(w)
        else: assert W.oldest()
def run(name,start,B,T,N0,limit,phase,report):
    W=World(start,B); live=[w for w in W.S if any(B(u,w) for u in W.S)]
    if phase=='level':
        level(W,live)
        while len(W.items)<N0:
            w=min(live,key=lambda s:W.x[s]); assert W.unused(w)>0; assert W.make(w)
    else:
        while len(W.items)<N0: W.oldest()
    n=0; low=9e9; stuck=0; worst=0; out=[]
    while len(W.items)<limit:
        n+=1; N=len(W.items)
        if int(n**.5)**2==n: W.oldest(); continue
        t=T(N); w=max(live,key=lambda s:t[s]*N-W.x[s])
        f=W.unused(w); low=min(low,f/N)
        if f<=0: stuck+=1; W.oldest(); continue
        assert W.make(w)
        if len(W.items) in report: out.append([len(W.items)]+[round(W.x[s]/len(W.items),4) for s in W.S])
    N=len(W.items); t=T(N); miss=max(abs(W.x[s]-t.get(s,0)*N) for s in live)
    pend=W.k
    print(f'{name:34s} phase1={phase:6s} items={N} stuck={stuck} least unused/N={low:.3g} largest miss (items)={miss:.1f} | every pair among the first {pend} items is done',flush=True)
    return W,out
def const(p):
    s=sum(p.values()); q={k:v/s for k,v in p.items()}; return lambda N:q
if __name__=='__main__':
    L=40000
    B=chain(2)
    run('one pair (.998,.001,.001)',[1,2],B,const({1:998,2:1,3:1}),6000,L,'level',[])
    run('one pair (.998,.001,.001)',[1,2],B,const({1:998,2:1,3:1}),6000,L,'oldest',[])
    run('one pair (.998,.001,.001) small N0',[1,2],B,const({1:998,2:1,3:1}),30,L,'oldest',[])
    run('one pair lopsided start 2000x,1y',[1]*2000+[2],B,const({1:1,2:1,3:1}),7000,L,'level',[])
    B4=chain(4); S=reach([1,2,4,8],B4); r=random.Random(3)
    run('ten random p',[1,2,4,8],B4,const({s:r.random()**4+.002 for s in S}),4000,L,'level',[])
    # shares with zeros: a zero meaning is kept at N^(3/4) items
    def zero(p,live):
        def T(N):
            z=[w for w in live if p.get(w,0)==0]; f=N**-.25; rest=1-f*len(z); return {w:(f if p.get(w,0)==0 else p[w]*rest) for w in live}
        return T
    W,_=run('one pair target (1,0,0)',[1,2],B,zero({1:1.0},[1,2,3]),3000,L,'level',[]); print('   shares',[round(W.x[s]/len(W.items),4) for s in W.S],'  N^(-1/4)=',round(len(W.items)**-.25,4))
    # silent parts and a silent item
    st=[1,2,4,8,16]; S=reach(st,split); live=[w for w in S if any(split(u,w) for u in S)]
    W,_=run('two silent triangles + silent item',st,split,const(dict(zip(live,[5,1,1,1,3,9]))),3000,L,'level',[]); print('   reach',S,'live',live,'shares',[round(W.x[s]/len(W.items),4) for s in S])
    W,_=run('  the same, oldest first phase 1',st,split,const(dict(zip(live,[5,1,1,1,3,9]))),3000,L,'oldest',[]); print('   shares',[round(W.x[s]/len(W.items),4) for s in S])
    # shares that never settle: the target turns slowly (in log N)
    def turnp(N):
        a=6*math.log(math.log(N+3)); q=[1+.8*math.cos(a),1+.8*math.cos(a+2.1),1+.8*math.cos(a+4.2)]; s=sum(q); return {1:q[0]/s,2:q[1]/s,3:q[2]/s}
    W,out=run('one pair, turning target',[1,2],B,turnp,3000,L,'level',{4000,8000,16000,32000,39000})
    for o in out: print('   ',o,[round(turnp(o[0])[s],4) for s in (1,2,3)])
