# All tables D of F2 on n labelled items (at least one other pair). Meaning = profile. When does ENACT's premise hold, and when does its conclusion "a silent pair [x,z] of start items is never enacted" fail?
import itertools, collections, random
from trace_lib import pc,mk
for n in range(2,7):
    P=list(itertools.combinations(range(n),2)); c=collections.Counter(); ex={}
    for m in range(1,1<<len(P)):
        img=mk(n,m,P); N=1<<n
        par=[0]*N
        for u in range(1,N):
            l=u&-u; par[u]=par[u^l]^1^(pc(img[l]&(u^l))&1)
        zero=[u for u in range(1,N) if img[u]==0]
        c['frames']+=1; indep=not zero; desc=all(par[u]==0 for u in zero); c['independent']+=indep; c['parity readable']+=desc
        X={1<<i for i in range(n)}; prof={img[u]:u for u in X}; todo=list(prof.values())
        while todo:
            u=todo.pop()
            for w,v in list(prof.items()):
                if pc(img[u]&v)&1 and img[u^v] not in prof: prof[img[u^v]]=u^v; todo.append(u^v)
        start={img[1<<i] for i in range(n)}
        sil=[(i,j) for i,j in itertools.combinations(range(n),2) if not pc(img[1<<i]&(1<<j))&1]
        hit=[(i,j) for i,j in sil if img[(1<<i)^(1<<j)] in prof]
        made=[(i,j) for i,j in hit if img[(1<<i)^(1<<j)] not in start]
        c['some silent pair [x,z] is present']+=bool(hit); c['... and got there by acts']+=bool(made)
        c['nothing is ever present']+=0 in prof; c['nothing present, no all-silent item']+= (0 in prof and 0 not in start)
        if desc: c['readable but a silent pair present']+=bool(hit)
        if hit and 'hit' not in ex: ex['hit']=([P[k] for k in range(len(P)) if m>>k&1],hit[0])
        if made and 'made' not in ex: ex['made']=([P[k] for k in range(len(P)) if m>>k&1],made[0])
    print(n,dict(c)); print('    first example present:',ex.get('hit'),'| by acts:',ex.get('made'))
# E1 with and without counting repeats
rnd=random.Random(1); ok=True
for _ in range(4000):
    n=rnd.randrange(2,7); P=list(itertools.combinations(range(n),2)); img=mk(n,rnd.randrange(1,1<<len(P)),P)
    L=[[i] for i in range(n)]
    for _ in range(12):
        a,x=rnd.choice(L),rnd.choice(L)
        if sum(pc(img[1<<i]&(1<<j)) for i in a for j in x)&1: L.append(a+x)
        if len(L[-1])>40: break
    for t in L:
        p=(len(t)+sum(pc(img[1<<t[i]]&(1<<t[j]))&1 for i in range(len(t)) for j in range(i+1,len(t))))&1
        s=[i for i in range(n) if t.count(i)&1]; p2=(len(s)+sum(pc(img[1<<i]&(1<<j))&1 for i,j in itertools.combinations(s,2)))&1
        ok&=p==1 and p2==1
print('E1: every made expression odd, counted with repeats and after cancelling:',ok)
