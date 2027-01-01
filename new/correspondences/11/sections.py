"""Exclude Q8 x C2 as a quotient of ANY subgroup of a Sylow 2 of PSp(4,3)."""
from itertools import product
def q(a,b):
    x,y=a%4,b%4
    return a^b^(4 if x*y and x%3+1!=y else 0)
def mul(x,y):
    a,b,s=x;c,d,t=y
    if s:c,d=d,c
    u,v=q(a,c),q(b,d)
    return (u^(v&4),v%4,s^t)
W=list(product(range(8),range(4),range(2)))
M=[[W.index(mul(x,y)) for y in W] for x in W]
I=frozenset([0])
def grow(H,g):
    S=set(H);todo=[g]
    while todo:
        x=todo.pop()
        if x in S:continue
        todo.extend(M[x][y] for y in S)
        todo.extend(M[y][x] for y in S)
        S.add(x);todo.append(M[x][x])
    return frozenset(S)
def check():
    assert all(M[x][M[y][z]]==M[M[x][y]][z] for x,y,z in product(range(64),repeat=3))
    L={I};todo=[I]
    while todo:
        H=todo.pop();rem=set(range(64))-H
        while rem:
            g=rem.pop()
            rem.difference_update(M[g][x] for x in H)
            K=grow(H,g)
            if K not in L:L.add(K);todo.append(K)
    print('subgroups',len(L))
    for n in [16,32,64]:
        count=0
        for H in L:
            if len(H)!=n:continue
            for N in L:
                if len(N)*16!=n or not N<=H:continue
                if any({M[x][y] for y in N}!={M[y][x] for y in N} for x in H):continue
                count+=1
                inv=[x for x in H if M[x][x] in N]
                central=[x for x in inv if all(M[x][y] in {M[M[y][x]][k] for k in N} for y in H)]
                assert len(inv)!=n//4 or len(central)!=len(inv)
        print('order',n,'index-16 normal pairs',count,'possible G',0)
if __name__=='__main__':check()
