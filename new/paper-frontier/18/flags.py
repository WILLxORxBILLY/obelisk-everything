"""Bruhat lengths by southwest ranks. Also test rank accounting on independent random words."""
from ledger import *
import random
def piv(A):
    B={};L=[]
    for row in A[::-1]:
        x=row
        while x:
            k=(x&-x).bit_length()-1
            if k not in B:B[k]=x;L.append(k);break
            x^=B[k]
        assert x
    return L[::-1]
def length(A):
    P=piv(A)
    return sum(i>j for l,i in enumerate(P)for j in P[l+1:])
def op(N,W):
    # Register order: gamma guards 0,1,2,4,5,6 then a then N tokens.
    core=[0,1,2,4,5,6]
    T=[1<<i for i in range(N+7)]
    for i in W:
        if i>=7:T[i],T[i+1]=T[i+1],T[i]
        elif i==3:
            T[1]^=T[6]^T[7];T[6],T[7]=T[7],T[6]
        else:
            u=T[core.index(i)]
            for l,v in enumerate(core+[3]):
                if H[i]>>v&1:T[l]^=u
    return T
def triangle(v):return v*(v-1)//2
def checkpass(N,W):
    T=op(N,W);M=N+7
    a=length(T[::-1]);b=length([int(f'{x:0{M}b}'[::-1],2)for x in T])
    for j in range(1,N):
        h=7+j;k=W.count(j+6);cost=sum(i>=j+6 for i in W)
        assert cost>=triangle(M)+max(a,b)-2*(triangle(h)+h*k)
    return a,b
def test(L):
    n=1+L;G,r,W=table(L)
    idx=[0]+process(n,W)[:2]+[len(W)]
    ans=[]
    for a,b in zip(idx,idx[1:]):
        assert process(n,W[a:b]);ans.append(checkpass(n,W[a:b]))
    A=op(n,W);M=n+7
    # Every output tail coordinate adds precisely the same form, containing every token.
    z=A[-1]^(1<<(M-1))
    assert z>>7==(1<<n)-1
    assert all((x^(1<<i)) in [0,z] for i,x in enumerate(A)) and all(x^(1<<i)==z for i,x in enumerate(A)if i>=7)
    assert triangle(M)-2*M<=length(A[::-1])<=sum(v[j%2] for j,v in enumerate(ans))
    print(n,ans,length(A[::-1]))
if __name__=='__main__':
    for L in [4,8,12,16,20,24,32,40,48,52,64,96,128]:test(L)
    rng=random.Random(18)
    for i in range(300):
        n=rng.randint(3,16)
        W=sweep(n)
        if i%2:W=W[::-1]
        A=[]
        for x in W:
            A.extend(rng.choices(range(7),k=rng.randrange(5)));A.append(x)
        assert process(n,A)
        checkpass(n,A)
    print('300 randomized contact tests passed')
