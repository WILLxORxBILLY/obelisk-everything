"""Odd fast obstruction via the rational transfer in TRANSFER.md."""
from math import gcd
from prefix import path,divide,multiply as mul,inverse
def rem(a,b):return divide(a,b)[1]
def div(a,b):return divide(a,b)[0]
def times(a,b,m):return rem(mul(a,b),m)
def top(a,b,d):
    # first d terms starting at 1/X
    return rem(div(a<<d,b),1<<d)
def solve(cols):
    piv={};kernel=[]
    for i,u in enumerate(cols):
        w=1<<i
        while u and u.bit_length() in piv:
            v,x=piv[u.bit_length()]
            u^=v;w^=x
        if u:piv[u.bit_length()]=u,w
        else:kernel.append(w)
    return kernel

def defect(n,r=0,info=False):
    assert n>=3 and n%2 and r>=0
    m=n//2; K=n-1; M=path(m);M2=mul(M,M)
    s=[gcd(2*i+1,n)//2 for i in range(n)]
    P=[path(i) for i in range(n)]
    g=[path(j) for j in s]
    B=[div(a,b) for a,b in zip(P,g)]
    V=[inverse(rem(a,M),M) for a in B]
    H=[mul(b,p) for b,p in zip(B,P[::-1])]
    active=[i for i in range(n) if i!=m and s[i]]
    assert not s[m^1]
    idx=[(i,j) for i in active for j in range(s[i])]
    cols=[]
    for i,j in idx:
        p=1<<j;v=rem(p<<1,g[i]);k=i^1
        # Basis component P_i = X^j, balanced on the center row.
        Z=mul(div(M,g[i]),p)
        F=times(div(mul(B[i],p),g[i]),V[i],M)^times(div(mul(B[k],v),g[i]),V[k],M)
        # The center mate contributes even though that row is not active.
        F^=times(div(mul(B[m^1],rem(Z<<1,M)),M),V[m^1],M)
        # Common sequence at infinity is C / M^2.
        C=mul(F,M)^Z
        z=0
        for a in active:
            u=top(mul(H[a],C),M2,s[a])
            if a==i:u^=top(mul(B[i],p),g[i],s[a])
            if a==k:u^=top(mul(B[k],v),g[i],s[a])
            z=(z<<s[a])^u
        if r:
            for a in range(n):
                u=top(mul(mul(P[a],P[K-a]),C),M2,r)
                if a==k:u^=top(mul(P[k],v),g[i],r)
                if a==m^1:u^=top(mul(P[a],Z<<1),M,r)
                z=(z<<r)^u
        cols.append(z)
    if info:return idx,solve(cols)
    return len(solve(cols))

def square(p,columns=False):
    """Half-size map for the prime square, only degree O(p) polynomials needed."""
    def trace(a):
        x,y=0,2
        for _ in range(a):x,y=y,x^(y<<1)
        return x
    s=p//2;g=path(s)
    cols=[]
    for j in range(s):
        b=pow(2*j+1,-1,p)
        J=inverse(trace(b),g)
        B=[times(trace((b*(2*k+1))%p),J,g) for k in range(s)]
        for u in range(s):
            x=rem(path(s-1)<<(u+1),g);v=0
            for k,l in enumerate(B):
                z=div(mul(x,mul(l,l)),g)
                v|=rem(z,g)<<(k*s)
            cols.append(v)
    if columns:return cols
    return len(solve([v^(1<<i) for i,v in enumerate(cols)]))

if __name__=='__main__':
    import json
    from pathlib import Path
    from repair import raw,np,smith
    data=[]
    for n in (9,15,21,25,27,33,35,39,45,49,55,65,69,81,105):
        d=defect(n);e=defect(n,1)
        assert e==0
        if n<=27:
            C,Y,P,mod=raw(n)
            W=[]
            for j in range(n+1):
                W.append(Y@P%8)
                P=C@P%8
            assert n*(n-1)-len(smith(np.vstack(W[:-1]),8))==d
            assert n*(n-1)-len(smith(np.vstack(W),8))==e
        data.append(dict(n=n,defect=d,one_more=e))
        print(n,d,e,flush=True)
    squares={p:square(p) for p in (3,5,7,11,13,17,19,23,29,31,37)}
    for p,v in squares.items():
        if p<=11:assert v==defect(p*p)
    print(squares)
    Path(__file__).with_name('transfer.json').write_text(json.dumps(
        dict(odd=data,prime_squares=squares),indent=1)+'\n')
