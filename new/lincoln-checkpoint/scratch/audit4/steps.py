"""One act at a time (audit 4). The process has no rounds of its own. What does item 0's part depend on between rounds?"""
import random
from collections import Counter
from ind import other,prod,base,norm,start,dist
from edge import chain
R='real'
def go(st,part,seed,both):
    """round 1 and round 2, each pair of items once, in a random order. both: do the two orders of a pair together.
    returns the number of moments at which the net sum of all traces that use an item too far off is not zero, by round"""
    D=dist(st,part); rnd=random.Random(seed)
    items=[(p,i,frozenset([i]),1) for i,p in enumerate(st)]; done=set(); out={}
    far=Counter()
    for t in (1,2):
        P=[(a,b) for a in range(len(items)) for b in range(len(items)) if other(items[a][0],items[b][0]) and (a,b) not in done]
        if both: P=[(a,b) for a,b in P if a<b]
        rnd.shuffle(P); bad=n=0; new=[]
        for a,b in P:
            for x,y in (((a,b),(b,a)) if both else ((a,b),)):
                done.add((x,y)); p,q=items[x],items[y]; w=prod(p[0],q[0],R); used=p[2]|q[2]
                new.append((w,q[1],used,t+1))
                if q[1] in part and any(D.get(i,99)>t for i in used): far[w[:2]]+=norm(w,R)
            n+=1; bad+=any(far.values())
        items+=new; out[t]=(bad,n,'at the end of the round: '+('zero' if not any(far.values()) else 'NOT zero'))
        assert not any(far.values()); far=Counter()
    return out,len(items)
if __name__=='__main__':
    c=chain(6)
    for both in (False,True):
        r=[go(c,{0},s,both) for s in range(6)]
        print('both orders together' if both else 'orders separate     ', [f"round 2: too-far part not zero at {o[2][0]} of {o[2][1]} moments, {o[2][2]}" for o,_ in r][:3])
    rnd=random.Random(4); a=b=0
    for t in range(60):
        st=start(rnd,3,6,R); o,_=go(st,{0},t,True); a+=o[2][0]; b+=o[2][1]
    print('60 random starts, both orders together, round 2: not zero at',a,'of',b,'moments; always zero when the round is complete')
