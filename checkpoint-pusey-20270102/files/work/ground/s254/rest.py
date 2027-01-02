src=open('/home/user/obelisk-everything/framework-20261223/checks/FliesApartScan.py',encoding='utf8').read(); exec(src[:src.index("acts={'own turn'")])
def anyways(W):          # an act taken at random that keeps number and sum, on any list of ways
    cl=collections.defaultdict(list)
    for s in range(1<<len(W)): w=[W[i] for i in range(len(W)) if s>>i&1]; cl[(len(w),sum(a for a,b in w),sum(b for a,b in w))].append(s)
    p=list(range(1<<len(W)))
    for g in cl.values():
        for a,b in zip(g,rng.permutation(g)): p[a]=int(b)
    return p
six=W[:]
def beat(st,act):
    at=collections.defaultdict(int)
    for (x,y,i) in st: at[(x,y)]|=1<<i
    return {(x+W[i][0],y+W[i][1],i) for (x,y),s in at.items() for i in range(len(W)) if act(x,y,s)>>i&1}
for nm,W in (('six ways and one seat to stand still',six+[(0,0)]),('six ways and two seats to stand still',six+[(0,0)]*2),('six ways, two seats to stand still, six ways twice as long',six+[(0,0)]*2+[(2*a,2*b) for a,b in six])):
    P=anyways(W); hold=one=grow=turned=0; least=[]
    for run in range(300):
        s=set(); n=int(rng.integers(2,13))
        while len(s)<n: s.add((int(rng.integers(-2,3)),int(rng.integers(-2,3)),int(rng.integers(len(W)))))
        J=[]; q=[Q(s)]
        for t in range(400):
            s=beat(s,lambda x,y,z:P[z])
            if t<40: q.append(Q(s))
        grow+=bool((np.diff(q,2)>=0).all()); ways={W[a[2]] for a in s}
        d=max(sq(a[0]-b[0],a[1]-b[1]) for a in s for b in s)**.5
        if len(ways)==1: one+=1
        else: least.append(d)
    print('3. %s, act at random, 300 runs of 400 beats: the growth of the spread never got smaller in %d; at the end all one way in %d, least width of the others %.0f links'%(nm,grow,one,min(least)))
