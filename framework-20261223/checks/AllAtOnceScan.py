"""Going and writing on one net (CHAIN step 606). Agent-written, Jan 2, 2027. Proof: AllAtOnce.lean.
Words, steps and marks as in step 602.
1. One place with d links, d = 1 to 6, and one link more that goes on from one of its neighbours. What is made from the steps and marks? Is the act that does all steps at the place at once among it, and is that act together with the mark of the link farther on?
2. Three nets, closed: the small cube, the Ellis session's net of three ties, and the net of step 490 with six links. Which marks does a step change, and which does the act that does all steps at one place at once? And what do the two do to the marks of a ring, taken together?"""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from StepWritesScan import Words, made
from SameCubeScan import closed
def rings(links,n,length): # all rings of that length, as sets of links
    at=[[] for _ in range(n)]
    for e,(i,j) in enumerate(links): at[i].append((e,j)); at[j].append((e,i))
    R=set()
    def go(path,pts):
        for e,j in at[pts[-1]]:
            if len(path)==length-1:
                if j==pts[0] and e not in path: R.add(frozenset(path+[e]))
            elif j not in pts and j>pts[0]: go(path+[e],pts+[j])
    for s in range(n): go([],[s])
    return R
if __name__=='__main__':
    out=[]
    for d in range(1,7):
        v=Words(d+2,[(0,i) for i in range(1,d+1)]+[(1,d+1)]); alone=made(v,[v.step(e) for e in range(d)]+[v.mark(e) for e in range(d)]); W=made(v,[v.step(e) for e in range(d+1)]+[v.mark(e) for e in range(d+1)]); a=0
        for e in range(d): a^=v.step(e)
        out.append((d,len(alone),len(W),a in W,(a^v.mark(d)) in W))
    print('1. (links at the place, words made there alone, words made with the one link farther on, all steps at once is made, and together with the mark of the link farther on)',out)
    L=4; at=lambda x,y,z: (x%L)*L*L+(y%L)*L+z%L; six=[(at(x,y,z),at(x+a,y+b,z+c)) for x,y,z in itertools.product(range(L),repeat=3) for a,b,c in ((1,0,0),(0,1,0),(0,0,1))]; cube=[(u,u|1<<b) for u in range(8) for b in range(3) if not u>>b&1]; A=closed(4,[1]); three=[(int(i),int(j)) for i,j in zip(*np.nonzero(np.triu(A)))]
    for nm,l,n,r in (('the small cube',cube,8,4),('three ties',three,256,10),('six links',six,64,4)):
        w=Words(n,l); m=len(l); own=[[e for e in range(m) if p in l[e]] for p in range(n)]; once=[]
        for o in own:
            a=0
            for e in o: a^=w.step(e)
            once.append(a)
        goes=all([f for f in range(m) if w.other(w.step(e),w.mark(f))]==[e] for e in range(m)); writes=all([f for f in range(m) if w.other(a,w.mark(f))]==o for a,o in zip(once,own)); pts={bin(a&((1<<n)-1)).count('1') for a in once}; R=sorted(rings(l,n,r),key=sorted)[:400]; keep=True; undo=True
        for q in R:
            x=0
            for e in q: x^=w.mark(e)
            keep&=not any(w.other(x,a) for a in once); undo&=all(w.other(x,w.step(e))==(e in q) for e in range(m))
        print('2.',nm,': a step changes just the mark of its own link',goes,'; all steps at one place at once change just the marks there',writes,', on so many points',sorted(pts),'; rings of',r,'looked at',len(R),': their marks together are kept by all that is done at one place at once',keep,', and undone by a step over one link of the ring, and by no other',undo)
