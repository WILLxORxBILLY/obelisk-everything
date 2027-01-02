"""One extra prepared axis. Row list excludes the implicit anchor b when outside."""
from synthesis import dot,turn,pack
from itertools import combinations

def locator(edges,n):
    # Greedily cut at least half the remaining nonzero differences.
    left=list({a^b for a,b in combinations([0]+edges,2)})
    rows=[]
    while left:
        row=0
        for j in range(n):
            block=[u for u in left if u.bit_length()==j+1]
            if 2*sum(dot(row,u) for u in block)<len(block):row|=1<<j
        rows.append(row)
        left=[x for x in left if not dot(row,x)]
    return rows

def lift(n,b,order):
    assert len(set(order))==len(order) and all(0<a<1<<n for a in [b]+order)
    seq=[b]+[a for a in order if a!=b]
    if len(seq)==1:return [b],[],[]
    seq.append(b)
    edges=[x^y for x,y in zip(seq,seq[1:])]
    ops=[actor for u in edges for actor in [(u,0),(u,1<<n)]]
    rows=locator(sorted(set(edges)),n)
    return seq,ops,rows

def test(n,b,order):
    a,ops,rows=lift(n,b,order)
    w=1<<n
    edges=[x^y for x,y in zip(a,a[1:])]
    for s in range(w):
        for skip in range(-1,len(ops)):
            z=(0,s)
            obs=[]
            for i,g in enumerate(ops):
                if i%2==0:obs.append(dot(b|w,z[1]))
                if i!=skip:z=turn(g,z)
            if not z[0]:
                assert z==(0,s) and obs==[dot(x,s) for x in a[:-1]]
            else:
                key=lambda x:pack(dot(x,r) for r in rows)
                j=list(map(key,edges)).index(key(z[0]))
                flip=int(bool(z[1]&w))
                assert turn((edges[j],flip*w),z)==(0,s)
                if len(set(edges))==len(edges):assert [x^(flip if k>j else 0) for k,x in enumerate(obs)]==[dot(x,s) for x in a[:-1]]
    return len(ops),rows

if __name__=='__main__':
    from itertools import permutations
    for m in range(1,6):
        for a in permutations(range(1,8),m):test(3,1,list(a))
    print("3 axes, all 3619 ordered panels of sizes 1 through 5 checked")
    print(test(6,63,[1,2,4,8,16,32,27,14,45,48]))
