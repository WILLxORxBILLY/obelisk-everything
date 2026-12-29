"""Enumerate arbitrary equivalences, including nonlinear codes. Replay named turns."""
from collections import Counter
from itertools import product, combinations

# Each value codes a nonzero meaning of a comparison plane. Each named
# actor fixes its own meaning and exchanges the two other ones.
def turn(a,x):
    return x if a==x else a^x

def partitions(n,w=(0,)):
    if len(w)==n:
        yield w
    else:
        for k in range(max(w)+2):
            yield from partitions(n,w+(k,))

def covers(record,target):
    return len(set(zip(record,target)))==len(set(record))

def refine(view,actions):
    while True:
        cols=[view]+[tuple(view[j] for j in g) for g in actions]
        keys={}
        w=tuple(keys.setdefault(k,len(keys)) for k in zip(*cols))
        if covers(view,w):
            return w
        view=w

def check():
    X=list(product((1,3,2),repeat=2))
    L,R=zip(*X)
    actions=[tuple(X.index((turn(a,x),y) if side==0 else (x,turn(a,y))) for x,y in X)
             for side,actors in enumerate([(1,2),(1,2,3)]) for a in actors]
    pairs=list(combinations(range(9),2))
    live=[]
    total=0
    for w in partitions(9):
        total+=1
        if all(covers(w,[w[j] for j in g]) for g in actions):
            if all(any(w[g[i]]!=w[i] for g in actions) for i in range(9)):
                live.append(w)
            else:
                assert max(w)==0
    assert len(live)==3 and total==21147
    cost=Counter(len(set(w)) for w in live)
    assert cost=={3:2,9:1}
    forced=[(i,j) for i,j in pairs if all(w[i]!=w[j] for w in live)]
    assert forced==[(i,j) for i,j in pairs if L[i]!=L[j] and R[i]!=R[j]]
    assert len(forced)==18
    binary=list(product((0,1),repeat=9))
    assert all(len(set(v))==1 for v in binary if all(covers(w,v) for w in live))
    hist=Counter(len(set(refine(v,actions))) for v in binary)
    assert hist=={1:2,3:12,9:498}
    print('partitions',total,'live reusable by size',dict(cost))
    print('forced pairs',len(forced),'of',len(pairs),'binary views by F22 size',dict(hist))

if __name__=='__main__':
    check()
