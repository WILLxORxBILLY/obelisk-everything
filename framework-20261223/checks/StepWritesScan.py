"""A step that leaves its mark on light writes (CHAIN step 602). Agent-written, Jan 2, 2027. Proof: StepWrites.lean.
Words as in step 558, with light on the links: a set of points, the links whose number is changed, and the links whose number is read.
1. A row of 4, 5 and 6 points. What can be made, and can a record be kept (one made thing other to three that are silent to each other and told apart, as in step 558), by steps alone, by steps that leave a mark nobody reads, and by steps with their marks?
2. The net of step 490, a closed one of 4 places each way, and the small cube: for each step all sets of three acts that it is other to and that are silent to each other. What are they?"""
import itertools
import numpy as np
one=lambda x: bin(x).count('1')
class Words: # a word is points, then changes, then reads, in one whole number
    def __init__(s,n,links): s.n=n; s.links=links; s.m=len(links)
    def step(s,e,light=True): i,j=s.links[e]; return 1<<i|1<<j|(1<<(s.n+e) if light else 0)
    def mark(s,e): return 1<<(s.n+s.m+e)
    def other(s,u,v): a,b=s.n,s.m; f=lambda x: (x&((1<<a)-1),x>>a&((1<<b)-1),x>>(a+b)); p,c,r=f(u); q,d,t=f(v); return (one(p&q)+one(c&t)+one(r&d))&1
def made(w,S):
    got=set(S); new=set(S)
    while new: new={x^y for x in new for y in S if w.other(x,y)}-got-{0}; got|=new
    return got
def record(w,W,S):
    tells={x:tuple(w.other(x,s) for s in S) for x in W}; kind={}
    for x in W: kind.setdefault(tells[x],x)
    V=sorted(kind.values(),key=lambda x:(one(x),x))
    for c in V:
        N=[a for a in V if w.other(a,c)][:400]
        for a,b in itertools.combinations(N,2):
            if w.other(a,b): continue
            for d in N:
                if d in (a,b) or w.other(a,d) or w.other(b,d): continue
                if any(w.other(a^b^d,x) for x in S): return True
    return False
def sides(links,n): # for each step: the sets of three among all steps and marks
    w=Words(n,links); at=[[] for _ in range(n)]
    for e,(i,j) in enumerate(links): at[i].append(e); at[j].append(e)
    kinds={}; count=set()
    for e in range(len(links)):
        i,j=links[e]; N=[('light',w.mark(e),None)]+[('end 1' if x in at[i] else 'end 2',w.step(x),x) for x in sorted(set(at[i]+at[j])-{e})]; k=0
        for t in itertools.combinations(N,3):
            if all(not w.other(a[1],b[1]) for a,b in itertools.combinations(t,2)): k+=1; z=tuple(sorted(a[0] for a in t)); kinds[z]=kinds.get(z,0)+1
        count.add(k)
    return kinds,count
if __name__=='__main__':
    w=Words(4,[(0,1),(1,2),(2,3)]); S=[w.step(e) for e in range(3)]+[w.mark(e) for e in range(3)]; span={0}
    for x in S: span|={x^y for y in span}
    span-={0}; W=made(w,S); print('1. four points in a row, steps with their marks : all words that can be put together',len(span),', told apart',len({tuple(w.other(x,y) for y in S) for x in span}),', made',len(W),', not made',len(span-W))
    for n in (4,5,6):
        w=Words(n,[(i,i+1) for i in range(n-1)]); E=range(n-1); out=[]
        for nm,S in (('steps alone',[w.step(e,False) for e in E]),('marks that nobody reads',[w.step(e) for e in E]),('steps with their marks',[w.step(e) for e in E]+[w.mark(e) for e in E])): W=made(w,S); out.append((nm,'made',len(W),'a record',record(w,W,S)))
        print('1. a row of',n,'points :',out)
    L=4; at=lambda x,y,z: (x%L)*L*L+(y%L)*L+z%L; net=[(at(x,y,z),at(x+a,y+b,z+c)) for x,y,z in itertools.product(range(L),repeat=3) for a,b,c in ((1,0,0),(0,1,0),(0,0,1))]; cube=[(u,u|1<<b) for u in range(8) for b in range(3) if not u>>b&1]
    for nm,l,n in (('the small cube',cube,8),('the net of step 490, 4 places each way',net,64)): k,c=sides(l,n); print('2.',nm,': three acts at once that a step writes on, by kind',k,'; how many for each step',sorted(c))
