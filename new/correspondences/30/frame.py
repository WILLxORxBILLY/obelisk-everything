from itertools import combinations
def dot(x,y):return (x&y).bit_count()%2
P=[(x,y)for x in range(1,8)for y in range(1,8)if dot(x,y)]
B=[e for e in combinations(range(1,8),3) if e[0]^e[1]^e[2]]
M=[[x in e and sum(dot(y,z)for z in e)==1 for x,y in P]for e in B]
E=[[i for i,v in enumerate(r)if v]for r in M]
L=[x+8*y for x,y in P]
S=[L[a]^L[b]^L[c] for a,b,c in E]
T=[int(i in (0,1,17,25)) for i in range(28)]
ed={4:16,2:1,12:0,13:16}
test=lambda w:all(len({w[j]^(j==a)for j,e in enumerate(E)if i in e})==1 for i,a in ed.items())
C=[0,2,2,0,1,2,1,0,1,1,1,1,0,1,1,0,1,2,2,1,2,2,2,2,0,0,0,0]
D={12:2,2:0,13:2,4:0}
color=lambda j,i:D[i] if ed.get(i)==j else C[i]
from itertools import permutations,product
rows=[(tuple(L[i]for i in w),j,tuple(color(j,i)for i in w)) for j,e in enumerate(E)for w in permutations(e)]
end=[dot(41,x)for x in S]

def dual(x):return (x>>3)|((x&7)<<3)
def pair(x,y):return dot(dual(x),y)
def turn(x,y):return y^(x if pair(x,y)else 0)
def sweep(p,x):
    for z in p:x=turn(z,x)
    return x
def echo(p):
    x=sweep(p,13)
    return pair(13,x),pair(51,x)
def cross(v,k):
    a,x=v[k:k+2]
    return v[:k]+(turn(a,x),a)+v[k+2:]
def check():
    assert len(rows)==168 and sorted(S)==sorted(L) and L[16]==13
    assert test(end) and sum(x!=y for x,y in zip(T,end))==8
    assert [q for q in range(64)if test([pair(q,x)for x in S])]==[13]
    for p,j,c in rows:
        assert all(not pair(a,b)for a,b in product(p,repeat=2))
        assert sorted(c)==[0,1,2]
        e,f=echo(p)
        assert e==end[j] and e*f==T[j]
        assert c==tuple(D[i] if i in D and e==int(i in (2,12))else C[i]for i in map(L.index,p))
        old=p+(13,);v=old
        for k in (2,1,0):v=cross(v,k)
        assert v==(sweep(p,13),)+p
        for k in (0,1,2):
            for _ in range(5):v=cross(v,k)
        assert v==old
        assert all(sweep(p,sweep(p,a))==a for a in range(64))
    print("168 ordered frames, 10752 sweep inversions, 168 closed positive braids")
    print("tag support", [j for j,x in enumerate(T) if x], "echo extras", [j for j,x in enumerate(T) if x!=end[j]])
    # Enumerate every one-pass linear readout, including constant flips.
    hist=set()
    for a in range(64):
        for b0 in range(64):
            v=tuple(pair(b0,sweep([L[i]for i in e],a)) for e in E)
            hist.add(v);hist.add(tuple(1-x for x in v))
    assert tuple(T) not in hist and min(sum(x)for x in hist if sum(x))==8
    print("4096 probe pairs, distinct words including complements",len(hist),"min nonempty support 8")
    # literal tag against aggregate-only binary linear queries
    masks={sum(pair(a,s)<<j for j,s in enumerate(S))for a in range(64)}
    full=(1<<28)-1
    yes=sum(t<<j for j,t in enumerate(T))
    good=lambda v:not(v&yes and v&(full^yes))
    one=lambda v:any(good(v&m)and good(v&~m)for m in masks)
    assert not any(one(m)and one(full^m)for m in masks)
    assert [int(not dot(6,s)and not dot(24,s)and dot(41,s))for s in S]==T
    print("aggregate linear query depth 3, one-sweep linear readout depth 2")
    # 3 vs 4 individual linear reads. On each branch try every next slot and mask.
    from functools import lru_cache
    ys=sum(T[j]<<k for k,(_,j,_)in enumerate(rows))
    q=[sum(dot(a,p[i])<<k for k,(p,j,c)in enumerate(rows)) for i in range(3)for a in range(1,64)]
    @lru_cache(None)
    def can(v,k):
        if not(v&ys and v&~ys):return True
        if k==0:return False
        if k==1:return any(v&m in (v&ys,v&~ys) for m in q)
        return any(can(v&m,k-1)and can(v&~m,k-1)for m in q if v&m not in (0,v))
    assert not can((1<<168)-1,3)
    tree=(1,(10,(54,(94,1,0),0),(54,(93,0,1),0)),(6,(24,0,(117,1,0)),(24,(94,1,0),0)))
    for p,j,_ in rows:
        h=tree
        while isinstance(h,tuple):
            i,a=divmod(h[0]-1,63)
            h=h[1+dot(a+1,p[i])]
        assert h==T[j]
    print("single-slot literal tag optimal binary depth 4")
    # force failure after removing a tag input, or changing its interpretation
    assert not test([0]*28) and not test(T[:16]+[1]+T[17:])
    assert L[4] in [L[i]for i in E[0]] and 4 in E[16] and color(0,4)!=color(16,4)
    # public input for the interactive plate
    return [dict(ids=e,profiles=[L[i]for i in e],s=S[j],old=[C[i]for i in e],goal=[color(j,i)for i in e],tag=T[j])for j,e in enumerate(E)]
if __name__=='__main__':check()
