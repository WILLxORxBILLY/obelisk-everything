"""Collision certificates in the kernel of the actor map."""
from collections import Counter

def check(A,hit,mask,xor,moves,last,full,trace):
    # One relation from each orbit. The covering test below uses only
    # isometries and explicit set equality, no group order assumption.
    reps = [1537,4672,7680,13056,7777,27667,10627,11393,19970,11779,
            32257,23575,15240,22019,32262,32640,9634,17475,30345]
    def members(k):
        return [a for a in A if k & mask(a)]
    def turn(k,b):
        return sum(mask(a^b if hit(a,b) else a) for a in members(k))
    seen=set(reps)
    queue=list(reps)
    for a in queue:
        for b in A:
            m=turn(a,b)
            if m not in seen:
                seen.add(m)
                queue.append(m)
    ker={k for k in range(1,1<<15) if k.bit_count()<=8 and not xor(members(k))}
    assert seen==ker
    print(len(reps),'generators cover',len(seen),'relations',sorted(Counter(k.bit_count() for k in seen).items()))
    # Find a pair of differing (S,P) with the same boosted span and
    # displacement modulo each relation. Only new support/parity cells matter.
    todo={k:{} for k in reps}
    tested=set()
    examples={}
    def visit(w,x,s,p):
        if len(w)==7:
            for a,y,b,_ in last[x]:
                u,v=s|b,p^b
                if not full[u] or (y,u,v) in tested:
                    continue
                tested.add((y,u,v))
                for k in list(todo):
                    if (k & ~u).bit_count()>1:
                        continue
                    key=(y,u|k,min(v,v^k))
                    if key in todo[k]:
                        examples[k]=[todo[k][key],w+[a]]
                        del todo[k]
                    else:
                        todo[k][key]=w+[a]
        else:
            for a,y,b,_ in moves[x]:
                if not todo:
                    return
                visit(w+[a],y,s|b,p^b)
    visit([],1,0,0)
    assert not todo
    def signature(w,k):
        S=sum(mask(a) for a in set(w))
        P=xor(mask(a) for a in w)
        return (trace(w)[-1],S|k if (k&~S).bit_count()<=1 else S,min(P,P^k))
    for k,(w,t) in examples.items():
        assert signature(w,0)!=signature(t,0)
        assert signature(w,k)==signature(t,k)
    K=[3038,13689,16039]
    Q=lambda x: ((x & (x>>1)) & 5).bit_count()%2
    assert xor(K)==0 and all(k.bit_count()>=9 and not xor(members(k)) for k in K)
    assert {(k.bit_count()%2,xor(Q(x) for x in members(k))) for k in K} == {(1,1),(1,0),(0,1)}
    return [{'relation':members(k),'words':examples[k]} for k in reps]
