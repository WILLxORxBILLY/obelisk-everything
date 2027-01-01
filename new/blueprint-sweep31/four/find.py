"""Fresh prefix search and exact trajectory checks. Python 3.10+, standard library."""
from itertools import product

# (left, width, post-filter mask, post-filter value). An absent mask is no read.
CNOT = [(3,2,0,0), (0,4,2,2), (0,2,9,1), (0,4,3,2),
        (0,4,8,8), (1,4,2,0), (0,4,25,25)]
DOCK = [(2,4,8,0), (0,4,12,0), (3,2,0,0), (0,4,57,17)]
SLIDE = [(2,4,20,4), (2,4,40,40), (2,4,52,48)]

def exhaustive(ops, code, goal, offset):
    # Separate from the search. No early pruning of bad tuples.
    witnesses=[]
    for inp,out in zip(code,goal):
        hits=[]
        for labels in product(*(range(w+1) for _,w,_,_ in ops)):
            z=inp
            ok=True
            for (a,w,m,b),j in zip(ops,labels):
                z ^= ((1<<j)-1)<<a
                ok &= (z&m)==b
            if ok:hits.append((labels,z))
        assert len(hits)==1 and hits[0][1]==out^offset,(inp,out,hits[:3])
        witnesses.append(hits[0][0])
    return witnesses

def bfs(n, code, goal, depth=None):
    # The first four bitsets are states carrying exactly one history,
    # tagged by its input. All remaining occupied states have >=2 histories.
    # Distinct tags may never meet on a surviving path for this injective task.
    M=1<<n
    one=[sum(1<<j for j in range(M) if j>>i&1) for i in range(n)]
    spans=[(a,w) for w in (2,4) for a in range(n-w+1)]
    def flip(s,k):
        b=one[k];step=1<<k
        return ((s&b)>>step)|((s&~b)<<step)
    def draw(s,a,w):
        r=list(s);covered=r[0]|r[1]|r[2]|r[3]|r[4]
        for k in range(a,a+w):
            s=tuple(flip(x,k) for x in s)
            for i,x in enumerate(s):
                r[4]|=covered&x
                r[i]|=x;covered|=x
        r[:4]=[x&~r[4] for x in r[:4]]
        return tuple(r)
    def filters(s,lo=0,m=0,b=0):
        if not min(s[:4]):return
        yield s,m,b
        occ=s[0]|s[1]|s[2]|s[3]|s[4]
        for i in range(lo,n):
            p=one[i]
            if occ&p and occ&~p:
                mask=m|(1<<i)
                yield from filters(tuple(x&~p for x in s),i+1,mask,b)
                yield from filters(tuple(x&p for x in s),i+1,mask,b|(1<<i))
    target={tuple(1<<(x^off) for x in goal)+(0,):off for off in range(M)}
    init=tuple(1<<x for x in code)+(0,)
    assert init not in target
    seen={init:None};queue=[init];radius=[1]
    while queue and (depth is None or len(radius)<=depth):
        fresh=[]
        for s in queue:
            for a,w in spans:
                for z,m,b in filters(draw(s,a,w)):
                    if z in seen:continue
                    seen[z]=(s,(a,w,m,b))
                    if z in target:
                        ops=[];u=z
                        while u!=init:
                            u,op=seen[u];ops.append(op)
                        assert len(ops)==len(radius)
                        return radius,ops[::-1],target[z]
                    fresh.append(z)
        radius.append(len(fresh));queue=fresh
    return radius,None,None

def reverse(ops, initial_mask, offset):
    # Input here is a clean output of the original word. Propagate the known
    # endpoint offset through the inverse. Unread guards are checked at exit.
    filters=[(initial_mask,0)]+[(m,b) for _,_,m,b in ops[:-1]]
    return [(a,w,m,b^(m&offset)) for (a,w,_,_),(m,b) in zip(reversed(ops),reversed(filters))]

def verify(n,code,goal,word,off):
    print('Word',word,'offset',off)
    labels=exhaustive(word,code,goal,off)
    print('Unique stops',labels)
    final=(1<<n)-1
    for c in code:final &= ~c
    inv=reverse(word,final,off)
    undo=exhaustive(inv,goal,code,off)
    assert undo==[js[::-1] for js in labels]
    print('Inverse',inv,'offset',off)
    levels,path,k=bfs(n,code,goal,len(word))
    print('Strict earlier frontiers',levels)
    print('First minimum witness',path,'offset',k)
    assert path and len(path)==len(word)
    exhaustive(path,code,goal,k)

if __name__=='__main__':
    assert __debug__
    separate=[0,2,16,18];near=[0,2,8,10];adjacent=[0,2,4,6]
    verify(6,separate,near,SLIDE,56)
    verify(6,near,adjacent,DOCK,23)
    verify(5,adjacent,[0,6,4,2],CNOT,25)
    levels,path,k=bfs(5,near,adjacent)
    assert not path and levels[-1]==0
    print('Five-cell docking exhausted at',levels,'total',sum(levels))
    print('PASS')

