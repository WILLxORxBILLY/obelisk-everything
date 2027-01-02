"""The rule of the Lincoln session's auditor: each thing meets the less deep before the deeper. Start x, y. [a, b] is made if a and b are other (by odd and even), means a + b, depth 1 + the deeper maker. a may act with b when a has met all that is less deep than b and other to a, and b likewise (all that can be made, there or not)."""
import itertools, collections, random
oth=lambda a,b:a!=0 and b!=0 and a!=b
def universe(D):
    U=[('x',1,0),('y',2,0)]; ids={('x',):0,('y',):1}; T=[(1,0,None),(2,0,None)]            # meaning, depth, makers
    for d in range(1,D+1):
        new=[(a,b) for a in range(len(T)) for b in range(len(T)) if oth(T[a][0],T[b][0]) and max(T[a][1],T[b][1])==d-1]
        for a,b in new: T.append((T[a][0]^T[b][0],d,(a,b)))
    return T
for D in (1,2,3): print('depth',D,'things in all',len(universe(D)))
def run(T,out=(),seed=0,free=False):
    """acts by chance under the rule, those in out are never done; ends when nothing may be done (up to the depth of T)"""
    ix={t[2]:i for i,t in enumerate(T) if t[2]}; n=len(T); there={0,1}; met=[set() for _ in T]; rng=random.Random(seed)
    need={}      # how many others less deep than d has a, by a's meaning
    cnt=collections.Counter((t[0],t[1]) for t in T)
    def less(m,d): return sum(c for (k,e),c in cnt.items() if e<d and oth(m,k))
    lessmet=[collections.Counter() for _ in T]; done=0; todo=[(a,b) for a in there for b in there if oth(T[a][0],T[b][0])]; waiting=todo
    top=max(t[1] for t in T)
    while True:
        ready=[]; rest=[]
        for a,b in waiting:
            if (a,b) in out: continue
            da,db=T[a][1],T[b][1]
            ok=free or (sum(lessmet[a][e] for e in range(db))==less(T[a][0],db) and sum(lessmet[b][e] for e in range(da))==less(T[b][0],da))
            (ready if ok else rest).append((a,b))
        if not ready: return done,len(there),len(rest)
        rng.shuffle(ready)
        for a,b in ready[:max(1,len(ready)//2)]:
            done+=1
            if b not in met[a]: met[a].add(b); lessmet[a][T[b][1]]+=1
            c=ix.get((a,b))
            if c is not None and c not in there:
                for z in there:
                    if oth(T[z][0],T[c][0]): rest+= [(z,c),(c,z)]
                there.add(c)
        waiting=rest+ready[max(1,len(ready)//2):]
if __name__=='__main__':
    for name,o in (('[y, x]',(1,0)),('[x, [x, y]]',(0,2)),('[[x, y], x]',(2,0)),('[[x, y], [x, y]] is no act; [y, [y, x]]',(1,3))):
        print(name,'left out, acts done till nothing may be done, things there; depth cut at 2, 3, 4:',[run(universe(D),{o},1)[:2] for D in (2,3,4)],flush=True)
