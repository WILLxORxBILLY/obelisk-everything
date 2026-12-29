"""Positive plane turns, two mutual triples, and their full action on possible inputs."""
from itertools import permutations,product,combinations
from collections import deque

def turn(a,x):
    return x if a==x else a^x

def row(x):
    return tuple(int(y!=x) for y in (1,2,3))

def view(s):
    return tuple(x!=y for x in s[0] for y in s[1])

def step(s,a):
    side=int(a[0]=='U')
    ref=s[side][int(a[1])-1]
    result=list(s)
    result[1-side]=tuple(turn(ref,x) for x in s[1-side])
    return tuple(result)

def run(s,w):
    for a in w: s=step(s,a)
    return s

acts=tuple(c+str(i) for c in 'TU' for i in (1,2,3))
states=list(product(permutations((1,2,3)),repeat=2))
p,q=('U1','T2'),('T3','U3')

def closure(gens):
    e=tuple(range(len(gens[0])))
    seen={e}
    todo=deque([e])
    while todo:
        x=todo.popleft()
        for g in gens:
            y=tuple(g[j] for j in x)
            if y not in seen:
                seen.add(y)
                todo.append(y)
    return seen

def actions(f):
    vals=sorted(set(map(f,states)))
    def gen(a):
        pairs={(f(x),f(step(x,a))) for x in states}
        assert len(pairs)==len(vals)
        return tuple(vals.index(dict(pairs)[v]) for v in vals)
    group=closure(list(map(gen,acts)))
    assert len({g[0] for g in group})==len(vals)
    cost=next(k for k in range(1,4) if any(
        len({tuple(g[i] for i in I) for g in group})==len(group)
        for I in combinations(range(len(vals)),k)))
    print('states',len(vals),'transformations',len(group),'minimum test inputs',cost)
    return len(group)

def main():
    old=states[0]
    new=step(old,'T1')
    for s in (old,new):
        print('from',s,'to',run(s,p),run(s,q))
    assert view(run(old,p))!=view(run(old,q)) and run(new,p)==run(new,q)
    total=0
    for x in states:
        for a in acts:
            y=step(x,a)
            assert y in states and step(y,a)==x and view(y)!=view(x)
            assert all(len(set(b))==3 and b[0]^b[1]==b[2] for b in y)
            # Equal-length, no repeated actors needed, literal ending collision.
            for n in (1,2):
                groups={}
                found=False
                for w in product(acts,repeat=n):
                    s=run(y,w)
                    t=view(run(x,w))
                    if groups.setdefault(s,t)!=t:
                        found=True
                        break
                assert found==(n==2)
            total+=1
    print('literal losses with minimum equal length two',total)
    assert actions(view)==36
    assert actions(lambda s:s)==972

if __name__=='__main__':
    main()
