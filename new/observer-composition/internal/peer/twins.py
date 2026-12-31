"""Two runs with the same profile word. No sampling, no duplicate ordered pair."""
from closure import B,T,Q
from itertools import combinations, count
from math import ceil

def pairs():
    # Arrival order of directed tasks, by birth time of the younger parent.
    for i in count(1):
        for j in range(i):
            yield j,i
            yield i,j

def twins(n):
    profiles=[1,2]
    a,b=set(),set()
    agenda=pairs()
    fifo={(x,y):pairs() for x in range(1,4) for y in range(1,4) if B(x,y)}
    def kind(edge):
        x,y=edge
        assert max(x,y)<len(profiles)
        return profiles[x],profiles[y]
    ref=32
    for i in range(n):
        if i<2:
            good=bad=[(1,0),(1,2)][i]
        else:
            bad=(3,1) if i==2 else next(e for e in agenda if e!=(0,1) and e not in b and B(*kind(e)))
            p=kind(bad)
            good=next(e for e in fifo[p] if e not in a and kind(e)==p)
        assert good not in a and bad not in b and bad!=(0,1)
        a.add(good)
        b.add(bad)
        x,y=kind(good)
        z=x^y
        assert (x,y)==kind(bad) and B(x,y)
        if i==2:
            assert good==(0,1) and bad==(3,1)
        # One common example of carried reference using every first maker.
        ref=T(x+16*(1-Q(x)),ref)
        profiles.append(z)
        yield good,bad,(x,y,z),ref

def coverage(n):
    rows=list(twins(n))
    g,b,p,r=zip(*rows)
    assert len(set(g))==len(set(b))==n
    values=[1,2]+[z for x,y,z in p]
    def through(edges,exceptOne):
        for x,y in pairs():
            if max(x,y)>=len(values):
                return max(x,y)
            if B(values[x],values[y]) and (x,y) not in edges and (not exceptOne or (x,y)!=(0,1)):
                return max(x,y)
    print(n,'aligned receipts | first unchecked roster size, complete / one omission',
          through(set(g),False),through(set(b),True),'| populations',[values.count(x) for x in range(1,4)])
    return rows

def separates(n,edges):
    adj=[0]*n
    for i,j in edges:
        adj[i]|=1<<j
        adj[j]|=1<<i
    return min(k for k in range(n+1) if any(all((adj[i]^adj[j])&sum(1<<x for x in S)
        for i,j in edges) for S in combinations(range(n),k)))

def audit():
    for n in range(2,12):
        assert separates(n,list(combinations(range(n),2)))==n-1
        assert separates(n,[(i,i+1) for i in range(n-1)])==ceil((n-1)/4)
        assert separates(n,[(0,i) for i in range(1,n)])==1
    print('Minimum separating comparison lists for cliques, paths and stars through 11 vertices passed')
    # Exact serial age debt. A new first maker must issue to each of
    # its old neighbors. None of those demands existed before its birth.
    rows=coverage(4096)
    for i,(g,b,p,r) in enumerate(rows[:7]):
        print(i+1,'good',g,'omitting',b,'profiles',p,'lifted reference',r)
    # Escape along the ray, never touching edge 0,1.
    seen={}
    for i in range(2048):
        a,b=4*i+2,4*i+3
        test=lambda x:int(abs(x-a)==1)^int(abs(x-b)==1)
        for j in range(a-1,b+2):
            if test(j):
                seen[j]=seen.get(j,0)+1
    assert max(seen.values())==1
    print('Ray | 2048 initial-edge productions | each start sees at most one output')
if __name__=='__main__':
    audit()
