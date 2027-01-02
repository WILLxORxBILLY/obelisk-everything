# As dry.py, but one act at a time, picked at random: 200 orders for each act left out. Does the order change where it stops?
import random
src=open('dry.py').read().split('def run(out):')[0]; exec(src)
def run1(out,rnd):
    done=set(); there=[1,2]; k=dict(K); d=dict(D)
    def ok(u,v): return all((u,w) in done for w in less(d[v]) if k[w]!=k[u]) and all((v,w) in done for w in less(d[u]) if k[w]!=k[v])
    while True:
        can=[(u,v) for u in there for v in there if k[u]!=k[v] and (u,v)!=out and (u,v) not in done and ok(u,v)]
        if not can: return frozenset(done)
        a=rnd.choice(can); k[a]=k[a[0]]^k[a[1]]; d[a]=1+max(d[a[0]],d[a[1]]); done.add(a); there.append(a)
rnd=random.Random(46)
for out in [(2,1),(1,(1,2)),((1,2),1)]:
    e={run1(out,rnd) for _ in range(200)}; print('left out',out,'ends found',len(e),'acts',sorted({len(x) for x in e}))
