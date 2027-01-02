"""Check asynchronous strategies by reachable finite process states and,
independently, by no-positive history languages. No fairness assumption."""
from core import *
from collections import deque
from math import gcd
def controller(d,trees,policy):
    # A state contains a local query prefix per side, or '!' for armed.
    # Arbitrarily paused serial polls, restarts, delivered writes. No retries
    # of an obsolete write. A single read returns one current actor comparison.
    initial=[(r,s,'','') for r in P for s in P]
    seen=set(initial);q=deque(initial);writes=0
    while q:
        r,s,*work=q.popleft();i=(r-s)%7;winner=int(i in (1,6))
        for e,tag in enumerate(work):
            if tag=='!' and winner!=e:return False,(r,s,work),len(seen)
            new=work.copy();a,b=r,s
            if tag=='!':
                if e:b=(s-1)%7
                else:a=(r+1)%7
                new[e]='';writes+=1
            else:
                tree=trees[e][(r,s)[e]][policy][2]
                for j in tag:tree=tree[1+int(j)]
                k=tree[0]
                bit=hit(d['rows'][(s,r)[e]],k)
                out=tree[1+bit]
                new[e]=tag+str(bit)if isinstance(out,list)else '!' if out else ''
            reset=work.copy();reset[e]=''
            for p in [(a,b,*new),(r,s,*reset)]:
                if p not in seen:seen.add(p);q.append(p)
    assert writes
    return True,writes,len(seen)
def language(D,e):
    # All ungranted-only traces, including arbitrary delays.
    def paths(tree,i,path):
        if isinstance(tree,int):
            if tree:yield path
            return
        for shift in P:
            j=(i+shift)%7
            if (j in (1,6))==bool(e):break
            v=hit(D['U'][tree[0]],j)
            yield from paths(tree[1+v],j,path+[(tree[0],j,v)])
    for d in P:
        for kind in ('static','live'):
            a=D[kind][-1]
            while isinstance(a,list):a=a[1+hit(D['U'][a[0]],d)]
            assert a==int((d in (1,6))==bool(e))
        assert not list(paths(D['live'][-1],d,[]))
    return next((p for i in P for p in paths(D['static'][-1],i,[])),None)
def wide(m,k):
    l=min(k,m-k);w=min(2*l,m-2*l)
    assert 0<w<=2*l and w<=m//2
    target=lambda d:int((min(d%m,-d%m,l)%2)!=(l%2))
    # Consecutive window starts in the proof coordinate, not free phase inputs.
    starts=[-l] if w==2*l else sorted(set(min(s,l-w+1)for s in range(-l+1,l,w)))
    windows=[list(range(j,j+w))for j in starts]
    assert len(starts)==(2*l+w-2)//w and all(len(set(u))==w for u in windows)
    covered={i for u in windows for i in u}
    assert all(i in covered for i in range(-l+1,l))
    assert not any(target(i)for i in range(-m,m) if i%m not in {j%m for j in covered})
    # Every circular window is a raw column, possibly complemented.
    U=[int((s<k) ^ ((s-k)%m<k))for s in range(m)]
    if sum(U)>m//2:U=[1-a for a in U]
    assert U.count(1)==w and sum(a!=U[i-1] for i,a in enumerate(U))==2
    # No negative run contains two members of one window for either owner.
    for u in windows:
        for i,j in itertools.combinations(u,2):
            if target(i)==target(j):
                assert target(i+1)!=target(i) and target(j-1)!=target(j) and (target(j+1)!=target(j) or target(i-1)!=target(i))
    assert any(target(i)for i in covered)
    return w,len(starts)+(w-1).bit_length()
if __name__=='__main__':
    polls=json.load(open('poll.json'))
    for t,d in json.load(open('pair.json')).items():
        T=polls[t];safe=controller(d,T,'live');assert safe[0]
        stale=controller(d,T,'static')
        bad=[(e,i,w)for e in (0,1)for i in P if (w:=language(T[e][i],e))]
        assert bool(bad)!=stale[0]
        print(t,'safe, commits, states',safe,'snapshot only',stale,'unsafe trees',len(bad),'first counterexample',bad[:1])
    n=0
    for m in range(3,82,2):
        for k in range(2,m,2):
            if gcd(m,k)>1:continue
            w,c=wide(m,k);n+=1
            if w==1:assert c>=m//2
    print(n,'window constructions m<=81. Singleton-window case uses only minority positions for its optimum.')
