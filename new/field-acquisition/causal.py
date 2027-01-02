"""Exact minimax for independent requests with announced release slots."""
from ordered import *

def cuts(release):
    # release[t] is zero-based. A row is visible before choosing its slot's word.
    C=[]
    for t,r in enumerate(release):
        if r<0 or r>t:raise ValueError("release must be between 0 and the slot")
        if not C or r>C[-1]:C.append(t)
    return C

def batch(b,rows):
    p=ones([b]+rows)
    if p is None:raise ValueError("group has no common direction")
    return [[(d,p)] for d in edge([b]+rows)]

def policy(n,b,requests,release):
    assert len(release)==len(requests) and rank([b]+requests)==len(requests)+1
    assert all(0<a<1<<n for a in [b]+requests)
    C=cuts(release)
    masks=[b]
    blocks=[]
    for i,j in zip(C,C[1:]+[len(release)]):
        assert all(t<=i for t in release[i:j])
        # No undisclosed label enters this decision.
        blocks.extend(batch(b,requests[i:j]))
        masks+=requests[i:j]+[b]
    return dict(n=n,sensor=b,masks=masks,requests=requests,release=release,cuts=C,
                blocks=blocks,turns=2*len(blocks))

def outside(n,L,annihilate=()):
    # Pick in the orthogonal complement, outside the previously disclosed span.
    kern=split([col(annihilate,u) for u in eye(n)])[1]
    return next(a for a in kern if rank(L+[a])>len(L))

def challenge(n,b,release,choose_frame):
    """Run the lower-bound adversary on a deterministic clean-frame policy.
    choose_frame(t,public,current) returns any invertible prepared matrix.
    This simulator may give the controller its entire revealed history.
    """
    m=len(release)
    C=cuts(release)
    assert n>=m+1
    U=()
    known=[b]
    M=eye(n)
    public=[None]*m
    price=0
    record=[]
    for i in range(m):
        for t,r in enumerate(release):
            if r!=i:continue
            forced=t in C and len(U)<len(C)
            a=outside(n,known,U if forced else ())
            known.append(a)
            public[t]=a
        N=tuple(choose_frame(i,tuple(public),M))
        assert len(N)==n and all(0<=v<1<<n for v in N)
        assert rank(N)==n and row(b,N)==public[i]
        D=plus(M,N)
        for x in eye(n):U=span(U,col(D,x))
        price+=2*rank(D)
        record.append([i,public[i],len(U),price])
        M=N
    price+=2*rank(plus(M,eye(n)))
    assert len(U)>=len(C) and price>=2*(m+len(C))
    return dict(requests=public,steps=record,turns=price)

def main():
    b=2
    seq=[1,4,8,16,32]
    schedules=[[0]*5,[0,0,2,2,4],list(range(5)),[0,1,0,2,1]]
    result={}
    for i,R in enumerate(schedules):
        z=policy(6,b,seq,R)
        def greedy(t,public,M):
            a=row(b,M)
            d=public[t]
            p=ones([a,d])
            return plus(M,outer(col(M,p),a^d,6))
        z['adversary_against_greedy']=challenge(6,b,R,greedy)
        result['Calendar'+str(i)]=z
    return result
if __name__=='__main__':print(json.dumps(main(),indent=2))
