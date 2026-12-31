"""A table-free circuit family. Bits may be 0, 1 or symbolic named wires."""
from itertools import combinations
from functools import reduce
from operator import xor
def dot(x,y):return reduce(xor,(a&b for a,b in zip(x,y,strict=True)),0)
def plus(x,y):return [a^b for a,b in zip(x,y,strict=True)]
def pairs(n):return list(combinations(range(n),2))
def zeros(n):return [[0]*n for _ in range(n)]
def unpack(n,r):
    A=zeros(n);e=pairs(n)
    for z,(i,j) in zip(r[:len(e)],e,strict=True):A[i][j]=A[j][i]=z
    return A,r[len(e):]
def mask(s):
    z=1;flags=[]
    for b in s:
        f=b&z
        flags.append(f)
        z=z^f
    return flags,z
def exchange(flags,v):
    # Exclusively swap the first element with the marked element. Permit no mark.
    assert len(flags)==len(v)
    toggles=[f&(x^v[0]) for f,x in zip(flags[1:],v[1:])]
    return [reduce(xor,toggles,v[0])]+plus(v[1:],toggles)
def swap(flags,v):return v[:1]+exchange(flags,v[1:])
def change(flags,A):
    B=[swap(flags,r) for r in A]
    return [swap(flags,list(r)) for r in zip(*B)]
def normalize(A,q):
    n=len(A)
    if n==2:return [],q
    row=A[0][1:]
    flags,_=mask(row)
    G=change(flags,A)
    s,t=G[0][2:],G[1][2:]
    P=swap(flags,q)
    l=P[:2];B=zeros(n-2)
    for i,j in pairs(n-2):
        B[i][j]=B[j][i]=G[2+i][2+j]^(s[i]&t[j])^(s[j]&t[i])
    rest=[b^(u&l[1])^(v&l[0])^(u&v) for b,u,v in zip(P[2:],s,t)]
    h,r=normalize(B,rest)
    return row+t+h,l+r
def expand(n,h,q):
    if n==2:return [[0,1],[1,0]],q
    row,t=h[:n-1],h[n-1:2*n-3]
    flags,_=mask(row)
    s=exchange(flags,row)[1:]
    B,r=expand(n-2,h[2*n-3:],q[2:])
    G=zeros(n);G[0][1]=G[1][0]=1
    for i,(u,v) in enumerate(zip(s,t),2):
        G[i][0]=G[0][i]=u
        G[i][1]=G[1][i]=v
    for i,j in pairs(n-2):
        G[i+2][j+2]=G[j+2][i+2]=B[i][j]^(s[i]&t[j])^(s[j]&t[i])
    P=q[:2]+[b^(u&q[1])^(v&q[0])^(u&v) for b,u,v in zip(r,s,t)]
    return change(flags,G),swap(flags,P)
def project(h,x):
    n=len(x)
    if n==2:return x
    row,t=h[:n-1],h[n-1:2*n-3]
    flags,_=mask(row)
    P=swap(flags,x)
    return [P[0]^dot(t,P[2:]),dot(row,x[1:])]+project(h[2*n-3:],P[2:])
def select(f,x,y):return [a^(f&(a^b)) for a,b in zip(x,y,strict=True)]
def join(n,h,q):
    if n==4:return h+q
    # The last 5 law bits are a nonzero 3-bit row and 2 twists.
    u,v=q[::2],q[1::2];s=h[-5:-2]
    flags,empty=mask(u)
    w=exchange(flags,v)
    escape=empty&w[0]
    out=select(escape,s,[0]*3)
    z=select(escape,u,s+[0]*(len(u)-3))
    return h[:-5]+out+h[-2:]+z+w[1:]
def split(n,c):
    L=n*(n-1)//2-1
    h=c[:L];w=c[L:]
    if n==4:return h,w
    s=h[-5:-2];t=n//2
    _,escape=mask(s)
    tag,b=w[:t],w[t:]
    row=select(escape,s,tag[:3])
    u=select(escape,tag,[0]*t)
    flags,_=mask(u)
    hidden=escape^dot(exchange(flags,u)[1:],b)
    v=exchange(flags,[hidden]+b)
    return h[:-5]+row+h[-2:],[j for p in zip(u,v) for j in p]
def compress(n,r):
    h,q=normalize(*unpack(n,r))
    return join(n,h,q)
def decompress(n,c):
    A,q=expand(n,*split(n,c))
    return [A[i][j] for i,j in pairs(n)]+q
def width(n):
    assert n>=4 and not n%2
    return len(pairs(n))+n-1-(n>=6)
def adjacent(x):return [x[i^1] for i in range(len(x))]
def role(q,x):return dot(q,x)^dot(x[::2],x[1::2])
def delta(n,z):
    k=width(n);c,a,x=z[:k],z[k:k+n],z[k+n:]
    h,q=split(n,c)
    A=project(h,a);X=project(h,x)
    b=dot(adjacent(A),X)
    fresh=1^role(q,A)
    after=plus(q,[fresh&u for u in adjacent(A)])
    return plus(c,join(n,h,after))+[b&u for u in a]+[b,role(q,X)]
def bits(x,n):return [x>>i&1 for i in range(n)]
def num(v):return sum(t<<i for i,t in enumerate(v))
def code(n,h,q):
    return num(compress(n,bits(h,len(pairs(n)))+bits(q,n)))
