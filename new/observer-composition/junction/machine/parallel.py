"""Execute literal F18 on entire columns of trials. No logical gate updates here."""
from lower import *
def columns(rows,n):
    return [sum(((x>>j)&1)<<i for i,x in enumerate(rows)) for j in range(n)]
def codes(z,k):
    return [sum(((x>>i)&1)<<j for j,x in enumerate(z)) for i in range(k)]
def execute(w,b,n,k,templates=T,spell=letters):
    mask=(1<<k)-1
    const={str(i):[(i>>j&1)*mask for j in range(4)] for i in (3,5,8)}
    S=[[v^mask,v,0,0] for v in b]+[[mask,0,0,0]]*(n-len(b))
    for op in w:
        t=target(op[0]);a,b,c,d=S[t]
        for s in spell(op,templates):
            x,y,z,u=S[op[1]] if s=='x' else S[op[2]] if s=='y' else const[s]
            g=(a&y)^(b&x)^(c&u)^(d&z)
            a^=g&x;b^=g&y;c^=g&z;d^=g&u
        assert a^b==mask and (c|d)==0
        S[t]=(a,b,c,d)
    return [v[1] for v in S]
def validate(w,pairs,n):
    ins,outs=zip(*pairs)
    r=execute(w,columns(ins,n),n,len(ins))
    assert r==columns(outs,n)
    return len(ins)
