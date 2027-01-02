"""Exhaustive shortest unsigned implementation on the exact 88 old calls.
Only extra contacts are effective writes to M by one of the six path actors."""
from pentagon import *
W=views['E']['work']
F=tuple(abs(v)for v in W[0]['actors'])
M=F[6]
MUST={i+1 for i,j in twins['E'].items() if j==i+2}
assert MUST=={23,29,37,66,74,80}
def arcs(m):
    return [(a,m^F[a])for a in range(6) if B[m][F[a]]]
@lru_cache(None)
def graph(i,m):
    u=W[i]
    H=gram([(g,0)for g in F[:6]+(m,abs(u['x']),abs(u['y']))])
    return H
def solve(bound,typed=False,arms=None,anchors=False):
    # First and last cut are the E entrance. Extra insertions before its
    # first mobile and after its final mobile are both legal. No U constraint
    # unless we explicitly require the shared anchor.
    @lru_cache(None)
    def options(i,m):
        h=graph(i%88,m)
        if typed:return h
        key,p=canonical(h)
        return key if len(p)==1 else None
    @lru_cache(None)
    def suffix(i,m,n,changed):
        if n<sum(j>=i+int(changed)for j in MUST):return False
        if i==88 and not n:return m==M
        if anchors and i==60 and not changed and m!=M:return False
        if options(i,m)is None:return False
        if i<88 and (changed or i not in MUST)and suffix(i+1,m,n,False):return True
        if n:
            for a,v in arcs(m):
                if (arms is None or a in arms) and suffix(i,v,n-1,True):return True
        return False
    seen=set();nodes=Counter()
    def rec(i,m,n,changed,path):
        nodes['visited']+=1
        if not suffix(i,m,n,changed):return None
        if i==88 and not n:
            assert m==M
            return path
        key=options(i,m)
        if key in seen:
            nodes['repeated']+=1
            return None
        seen.add(key)
        ans=None
        if i<88 and (changed or i not in MUST):
            ans=rec(i+1,m,n,False,path)
        if n and ans is None:
            for a,v in arcs(m):
                if arms is not None and a not in arms:continue
                ans=rec(i,v,n-1,True,path+[(i,a)])
                if ans is not None:break
        seen.remove(key)
        return ans
    answer=rec(0,M,bound,False,[])
    print('typed'if typed else 'anonymous',bound,'visits',nodes['visited'],'repeats pruned',nodes['repeated'],'witness',answer)
    return answer
def audit():
    assert Counter(u['dst']for u in W)=={7:60,8:28}
    q=[u['dst']for u in W]
    assert all(q!=rot(q,i)for i in range(1,88))
    for d in [7,8]:
        assert {u['src']for u in W if u['dst']==d}==set(range(6))
    grades={M};todo=[M]
    for m in todo:
        for a,z in arcs(m):
            if z not in grades:grades.add(z);todo.append(z)
    assert len(grades)==21
    print('marker graph',len(grades),'vertices,',sum(len(arcs(m))for m in grades)//2,'edges')
    # Rigidity obstruction to any two-grade marker, regardless of the lap length.
    for a,jrange in [(2,[37]),(4,[79,81])]:
        for i in jrange:
            k,R=canonical(graph(i,M^F[a]))
            assert len(R)>1
            print('nonrigid at',i,'toggle by',a,'canonical ties',R)
    assert solve(6,True,[2],True)is None
    assert solve(8,True,[2],True)
    assert solve(6)is None
    assert solve(8)is None
    v=solve(10,arms=[2,4],anchors=True)
    assert v
    for t in D:
        G=start(t);m=G[6]
        for i,a in v:m=hot(G[a],m)
        assert m==inv(G[6])
        print(t,'ten forwards invert marker sign')
if __name__=='__main__':audit()
