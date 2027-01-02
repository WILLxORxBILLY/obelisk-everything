"""Anonymous parent acquisition on all independent charts for 32 and 64."""
from itertools import combinations,product,permutations
from collections import Counter
D=[22,41,73,134,97,146,148,104]
def pair(a,b):return sum((a>>i&1)*(row&b).bit_count() for i,row in enumerate(D))%2
def turn(p,a):return a^p if pair(p,a) else a
def span(ps):
    h={0}
    for p in ps:h|={x^p for x in h}
    return h
def dial(ps):
    hits=sum(pair(x,y)for x in ps[:2]for y in ps[2:])
    return {0:'Silence',2:'Stripe',4:'Star'}[hits]
def step(saved,p):
    # All comparisons involve the output of the single actor turn.
    z=turn(p,96)
    if not pair(96,z):return 'Stripe'
    t=z^96
    if saved is None:return t
    if pair(32,t)==pair(32,saved):return saved
    return 'Star' if pair(t,saved)else 'Silence'
S=sorted(span([3,35,4,68]))
def groups(x):return [(a,b)for a,b in combinations(S,2)if a^b==x and pair(a,b)]
worlds=[a+b for a,b in product(groups(32),groups(64))if len(span(a+b))==16]
if __name__=='__main__':
    assert len(worlds)==12
    c=Counter(dial(w) for w in worlds)
    assert c=={'Star':2,'Silence':2,'Stripe':8}
    print('counts',sorted(c.items()))
    for w in worlds:
        for p in w:
            state=step(None,p)
            if isinstance(state,str):assert state==dial(w)
            else:
                assert state==p
                out={step(state,q)for q in w}
                assert out=={state,dial(w)}
        for seq in permutations(w):
            state=None
            for t,p in enumerate(seq,1):
                state=step(state,p)
                if isinstance(state,str):break
            assert t<=3 and state==dial(w)
    print('all 288 permutations and all repeated-state transitions pass')
    for g in [(4,68),(39,103),(36,100)]:
        w=(3,35)+g
        assert w in worlds
        print(dial(w),w,[(pair(32,x),pair(64,x))for x in w])
