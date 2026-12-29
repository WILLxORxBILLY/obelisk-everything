"""Independent finite checks by direct population votes and individual word pairs."""
from itertools import product,combinations,combinations_with_replacement
from functools import lru_cache

# Positions 0,1,2 represent c,b,a. X crosses, P retains the current product.
X,P=3,4
menu=range(5)
def step(s,a):
    i,pop=s
    if a==X: return ((i+1)%3,pop)
    y=i if a==P else a
    return i,tuple(sorted(pop+(y,)))

def run(s,w):
    for a in w: s=step(s,a)
    return s

@lru_cache(None)
def view(s):
    # The fourth meaning has index 3. Compute the actual majority, without margins.
    all_=(0,1,2,3)+s[1]
    return tuple(2*sum(x!=3 and x!=y for x in all_)>len(all_) for y in range(3))

def words(alphabet,n):
    for k in range(n+1): yield from product(alphabet,repeat=k)

def subsets(letters):
    for k in range(len(letters)+1): yield from combinations(letters,k)

def cells(s,letters):
    # Exact residual key proved in Menu.md. Independent of the preservation test.
    i,pop=s
    phases=range(3) if X in letters else [i]
    emissions={step((j,()),a)[1][0] for j in phases for a in letters if a!=X}
    table=tuple((j+i)%3 for j in range(len(phases))) if P in letters else ()
    if not emissions: return view(s)
    def key(y):
        m=len(pop)-2*pop.count(y)
        if emissions=={y}: return max(0,m)
        if y not in emissions: return min(1,m)
        return m
    return (table,tuple(map(key,range(3))))

def direct():
    # At birth, search for a collision defeating each proposed fixed menu
    # except the unique solution. The finite search is a control only.
    for i in range(3):
        s=(i,())
        for S in subsets(tuple(menu)):
            # Bounded observations of *all* one-step alternative states
            # checked against the residual keys, including arbitrary phases.
            trials=[(j,p) for j in range(3) for k in range(3)
                    for p in combinations_with_replacement(range(3),k)]
            labels=[cells(t,S) for t in trials]
            pairs={(u,v) for u,v in combinations(range(len(trials)),2)
                   if labels[u]!=labels[v]}
            for w in words(S,6):
                if not pairs: break
                disp=[view(run(t,w)) for t in trials]
                pairs={(u,v) for u,v in pairs if disp[u]==disp[v]}
            assert not pairs,(S,pairs)
            observed=set(menu)
            for a in menu:
                seen={}
                for u in words(S,4):
                    pre=cells(run(s,u),S)
                    post=cells(run(step(s,a),u),S)
                    if seen.setdefault(post,pre)!=pre:
                        observed.remove(a)
                        break
            assert (observed==set(S))==(set(S)==set(menu)-{X}), (i,S,observed)
    print('bounded fixed-menu check at birth: 96 cases, 3 solutions, each excludes only X')

def repeated():
    # For the three-command model compare the actual displays of short
    # competing traces. Every inequivalent pair has a finite test in our bound.
    commands=(0,X,P)
    states=sorted({run((0,()),w) for w in words(commands,6)})
    pairs=set(combinations(range(len(states)),2))
    start=len(pairs)
    for w in words(commands,11):
        if not pairs: break
        answers=[view(run(s,w)) for s in states]
        pairs={(u,v) for u,v in pairs if answers[u]==answers[v]}
    assert not pairs
    for s in states:
        i=s[0]
        j=(-i-1)%3
        u,v=(X,)*j+(P,),(X,)*j+(0,)
        assert run(s,u)!=run(s,v)
        assert run(step(s,X),u)==run(step(s,X),v)
    print('three commands: reachable states through length 6',len(states),'pairs separated',start)

if __name__=='__main__':
    direct()
    repeated()
