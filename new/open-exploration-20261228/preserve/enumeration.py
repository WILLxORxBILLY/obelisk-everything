"""Independent finite controls. No imports from the research solver."""
from itertools import product

def orbit(s, moves):
    seen = {s}
    pending = [s]
    while pending:
        current = pending.pop()
        for g in moves:
            u = g[current]
            if u not in seen:
                seen.add(u)
                pending.append(u)
    return seen

def machines(N):
    # States encode synchronized pairs at the same suffix.
    count=kept=0
    maps=list(product(range(N),repeat=N))
    for a,b in product(maps,repeat=2):
        pair=[[g[i]*N+g[j] for i in range(N) for j in range(N)] for g in (a,b)]
        singles=orbit(0,(a,b))
        pairs=[orbit(s,pair) for s in range(N)]
        for view in maps:
            keep=set()
            for s in singles:
                count+=1
                rel={(view[z//N],view[z%N]) for z in pairs[s]}
                # A record after the word (second component) determines the first.
                if len({r for _,r in rel})==len(rel):
                    kept+=1
                    keep.add(s)
                    assert len({p for p,_ in rel})==len(rel)==len({view[u] for u in singles})
            for g in (a,b):
                if g[0] not in keep:
                    continue
                for t in pairs[g[0]]:
                    s,u=divmod(t,N)
                    rel={(view[z//N],view[z%N]) for z in orbit(g[0]*N+u,pair)}
                    assert (s in keep)==(len({r for _,r in rel})==len(rel))
                x=g[0]
                for _ in range(6):
                    if all(view[z//N]==view[z%N] for z in pairs[x]):
                        break
                    x=g[x]
                else:
                    raise AssertionError("no return")
    print(N,"states, reachable state comparisons",count,"preserving",kept)

def turns():
    def B(v,w):
        return ((v&5 & (w>>1)).bit_count()+(w&5 & (v>>1)).bit_count())%2
    N=16
    turn=[[x^a if B(a,x) else x for x in range(N)] for a in range(N)]
    pair=[[g[i]*N+g[j] for i in range(N) for j in range(N)] for g in turn]
    signatures=[sum(B(x,c)<<(c-1) for c in range(1,N)) for x in range(N)]
    comparisons=preserved=changed=0
    for mask in range(1,1<<(N-1)):
        M=[a for a in range(1,N) if mask>>(a-1)&1]
        moves=[pair[a] for a in M]
        seen=set()
        for start in range(N*N):
            if start in seen:
                continue
            O=orbit(start,moves)
            seen.update(O)
            # All generators are involutions, so this is also the joint
            # orbit of each member. Test mutual recovery for arbitrary starts.
            safe=len({z%N for z in O})==len(O)==len({z//N for z in O})
            for z in O:
                x,y=divmod(z,N)
                assert safe==((signatures[x]^signatures[y])&mask==0)
                comparisons+=1
                preserved+=safe
                changed+=safe and x!=y
    print("two planes, nonempty menus",mask,"ordered pairs",comparisons,
          "preserving",preserved,"distinct",changed)

if __name__=="__main__":
    machines(3)
    turns()
