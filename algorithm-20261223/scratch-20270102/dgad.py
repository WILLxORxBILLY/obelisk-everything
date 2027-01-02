import itertools
# vertices: x, b, p0, p1, p2 (palette coloured 0,1,2), internal w1, w2; b is Boolean (adjacent to p2)
base=['x','b','p0','p1','p2']
def rel(nbr1,nbr2):
    out=set()
    for x in range(3):
        for b in (0,1):
            col={'x':x,'b':b,'p0':0,'p1':1,'p2':2}
            ok1=any(all(w!=col[v] for v in nbr1) for w in range(3)) if nbr1 is not None else True
            ok2=any(all(w!=col[v] for v in nbr2) for w in range(3)) if nbr2 is not None else True
            if ok1 and ok2: out.add((x,b))
    return out
subsets=[s for r in range(1,6) for s in itertools.combinations(base,r)]
for a in range(3):
    want={(x,0 if x==a else 1) for x in range(3)}
    found=None
    for s1 in subsets:
        for s2 in [None]+subsets:
            if rel(s1,s2)==want: found=(s1,s2); break
        if found: break
    print("a =",a,"gadget: w1 adjacent to",found[0],"| w2 adjacent to",found[1])
