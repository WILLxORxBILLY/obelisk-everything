"""Uniform controller for one uncertain coefficient, plus a failed commitment."""
from ordered import *

def fork(n,b,x,y,secret,early=False,broken=False):
    # First step is independent of y and of the coefficient.
    u=ones([b,x])
    if u is None:raise ValueError('invalid prefix')
    B=(b,x,y)
    if rank(B)<3:raise ValueError('require three independent masks')
    t=dot(u,y)
    # Second direction still uses no secret.
    v=solve(B,[1,0,0] if t else [1,1,1])
    w=solve(B,[1,1,0] if t else [1,0,0 if early and secret else 1])
    A=[b,x,y,b^x,b^y^(x*secret),x^y,b]
    V=[u,v,w]
    M=eye(n)
    blocks=[]
    for i,(a,c) in enumerate(zip(A,A[1:])):
        block=[]
        if i==3:
            if not t and secret and not early and not broken:
                e=solve(B,[0,0,1])
                G=plus(M,outer(e,b^x^y,n))
                block+=factor(M,G)
                M=G
                w^=e
            V+=([u,v,u^v^w] if secret else [v,u,w])
        G=plus(M,outer(V[i],a^c,n))
        if not rank(G)==n:
            assert broken
            actor=solve([col(M,j) for j in eye(n)],[dot(a^c,j) for j in eye(n)])
            return dict(n=n,sensor=b,masks=A[:i+2],blocks=blocks+[[(actor,V[i])]],fail=i)
        block+=factor(M,G)
        blocks.append(block)
        M=G
    assert M==eye(n)
    return dict(n=n,sensor=b,masks=A,blocks=blocks,turns=2*sum(map(len,blocks)))

if __name__=='__main__':
    from check_order import verify
    for n in (3,4):
        from itertools import permutations
        for b,x,y in permutations(range(1,1<<n),3):
            if rank([b,x,y])!=3:continue
            late=[fork(n,b,x,y,t) for t in (0,1)]
            assert late[0]['blocks'][:3]==late[1]['blocks'][:3]
            for p in late:
                verify(p)
                assert p['turns']<=14
            for t in (0,1):
                p=fork(n,b,x,y,t,True)
                verify(p)
                assert p['turns']==12
    print("PASS fork policies on every ordered independent triple in dimensions three and four")
