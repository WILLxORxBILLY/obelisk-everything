# One x and one y. All lawful histories of up to 5 acts, by brute force. 1: a thing is evidence of just its own makings. 2: what is in step.
def kind(t): return {'x':1,'y':2}.get(t) or kind(t[0])^kind(t[1])
def depth(t): return 0 if isinstance(t,str) else 1+max(map(depth,t))
def into(t): return frozenset() if isinstance(t,str) else frozenset([t])|into(t[0])|into(t[1])
H=[()]; layer=[()]; sizes=[1]
for n in range(5):
    new=[]
    for h in layer:
        there=['x','y']+list(h)
        for u in there:
            for v in there:
                if kind(u)!=kind(v) and (u,v) not in h: new.append(h+((u,v),))
    layer=new; H+=new; sizes.append(len(new))
    if len(new)>60000: break
print('lawful histories by number of acts',sizes)
have={}
for h in H:
    s=frozenset(h)
    for t in h: have[t]=have.get(t,s)&s
print('things made',len(have),'of them evidence of just their own makings',sum(have[t]==into(t) for t in have))
def step(h):
    for i,t in enumerate(h):
        d=depth(t)-1
        if d==0: continue
        T=['x','y']
        for _ in range(d-1): T=['x','y']+[(u,v) for u in T for v in T if kind(u)!=kind(v)]
        if any(kind(u)!=kind(v) and (u,v) not in h[:i] and max(depth(u),depth(v))<d for u in T for v in T): return False
    return True
print('in step',[sum(step(h) for h in H if len(h)==n) for n in range(len(sizes))])
