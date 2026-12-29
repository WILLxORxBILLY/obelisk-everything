"""All positive crossings of the four comparison states."""
def step(bits,act):
    p,q,r=bits
    if act=='L':
        assert p
        return p,r,q^r
    assert act=='R' and q
    return p^r,q,p

def run(x,w):
    for a in w: x=step(x,a)
    return x

states=dict(zip("ABCD",[(1,1,0),(1,0,1),(1,1,1),(0,1,1)]))
witnesses=[
    ('AB','L','LLR','BD','C'),('AC','L','RR','BD','A'),
    ('BC','LR','LLL','DB','C'),('CA','R','LL','DB','C'),
    ('CD','R','RRL','DB','A'),('DA','RL','RRR','BD','A')]
edges={(s,step(x,a)) for s,x in states.items() for a,b in zip('LR',x) if b}
assert len(edges)==6
for (i,j),u,v,(p,q),r in witnesses:
    x,y=states[i],states[j]
    edges.remove((i,y))
    assert x[:2]!=y[:2] or step(x,'L')[:2]!=step(y,'L')[:2]
    assert (run(x,u),run(x,v))==(states[p],states[q])
    assert states[p][:2]!=states[q][:2]
    assert run(y,u)==run(y,v)==states[r]
assert not edges
print('F19 positive crossing witnesses',len(witnesses))
