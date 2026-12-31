"""Literal line trees. Public methods take or return unsigned integer addresses.
Refusals raise ValueError. Labels 1..63 stand for explicitly installed ports."""
from itertools import product
V=range(1,64)
H=10
T=(0,1)
def need(p):
    if not p:raise ValueError("invalid literal line or code")
def partner(x):return ((x&21)<<1)|((x&42)>>1)
def hit(x,z):return (partner(x)&z).bit_count()%2
def ways(t,u,v):
    return 16-int((u,v)==(0,0))-int((u,v)==(0,t))-int((u,v)==(t,0))
def perstart(n):
    a,b=C[n]
    return 30*a+32*b
C=[(0,0),(0,1)]
for n in range(2,H+1):
    C.append(tuple(sum(ways(t,u,v)*C[i][u]*C[n-i][v]
        for i in range(1,n) for u in T for v in T) for t in T))
base=[0,63]
for n in range(1,H+1):base.append(base[-1]+63*perstart(n))
limit=base[-1]

def remove(x,b):
    return (x&(b-1))|((x>>1)&-b)
def fill(d,b,row,rhs):
    x=(d&(b-1))|((d&-b)<<1)
    return x | (b if ((x&row).bit_count()&1)!=rhs else 0)

class Chart:
    """One or two independent equations, excluding zero and the named ends."""
    def __init__(self,x,t,z=None,v=None):
        a=partner(x);p=a&-a
        self.rows=[(p,a,t)]
        banned=[0,x]
        if z is not None:
            b=partner(z)
            if b&p:b^=a;v^=t
            q=b&-b
            need(q>0)
            self.rows.append((q,b,v))
            banned.append(z)
        self.cols=sorted([k[0] for k in self.rows],reverse=True)
        def fits(y):
            return all((y&r).bit_count()%2==u for _,r,u in self.rows)
        self.holes=sorted(self.raw(y) for y in banned if fits(y))
    def raw(self,y):
        for b in self.cols:y=remove(y,b)
        return y
    def read(self,d):
        need(0<=d<(64>>len(self.rows))-len(self.holes))
        for h in self.holes:d+=int(d>=h)
        for b in self.cols[::-1]:
            d=fill(d,b,0,0)
        for b,row,rhs in self.rows[::-1]:
            if (d&row).bit_count()%2!=rhs:d^=b
        return d
    def rank(self,y):
        r=self.raw(y)
        i=r-sum(h<r for h in self.holes)
        need(self.read(i)==y)
        return i
def end(x,t):return Chart(x,t)
def middle(x,u,z,v):return Chart(x,u,z,v)
def pack(n,x,z,r):
    need(0<=n<=H and x in V and z in V)
    if n==0:
        need(x==z and r==0)
        return x-1
    t=hit(x,z)
    need(x!=z and 0<=r<C[n][t])
    return base[n]+(x-1)*perstart(n)+30*t*C[n][0]+end(x,t).rank(z)*C[n][t]+r
def unpack(code):
    need(0<=code<limit)
    if code<63:return 0,code+1,code+1,0
    n=next(i for i in range(1,H+1) if code<base[i+1])
    x,res=divmod(code-base[n],perstart(n)); x+=1
    threshold=30*C[n][0]
    t=int(res>=threshold)
    d,r=divmod(res-t*threshold,C[n][t])
    return n,x,end(x,t).read(d),r
def load(x,a):
    need(x in V and (a==0 or (a in V and hit(x,a))))
    return pack(int(a!=0),x,x^a,0)
def blocks(n,t):
    offset=0
    for i in range(1,n):
        for u,v in product(T,repeat=2):
            step=C[i][u]*C[n-i][v]
            if not step:continue
            top=offset+step*ways(t,u,v)
            yield i,u,v,offset,top,step
            offset=top
def join(left,right):
    i,x,y,l=unpack(left)
    j,b,z,r=unpack(right)
    n=i+j
    need(i and j and n<=H and y==b and x!=z)
    u,v,t=hit(x,y),hit(y,z),hit(x,z)
    for k,p,q,start,stop,step in blocks(n,t):
        if (k,p,q)==(i,u,v):
            d=middle(x,u,z,v).rank(y)
            return pack(n,x,z,start+d*step+l*C[j][v]+r)
    raise AssertionError
def split(code):
    n,x,z,r=unpack(code)
    need(n>=2)
    for i,u,v,start,stop,step in blocks(n,hit(x,z)):
        if r<stop:
            d,a=divmod(r-start,step)
            l,b=divmod(a,C[n-i][v])
            y=middle(x,u,z,v).read(d)
            return pack(i,x,y,l),pack(n-i,y,z,b)
    raise AssertionError
def tree(code):
    n,x,z,r=unpack(code)
    if n<2:return (x,x^z)
    return tuple(tree(c) for c in split(code))
def rank(node):
    a,b=node
    if isinstance(a,int):return load(a,b)
    return join(rank(a),rank(b))
def path(x,w):
    if not w:return load(x,0)
    c=load(x,w[0])
    for a in w[1:]:
        x=unpack(c)[2]
        c=join(c,load(x,a))
    return c

def J(a,b):
    try:return join(a,b)
    except ValueError:return 0
def S(c):
    try:return split(c)
    except ValueError:return 0,0
def stage1(a,b,c):return a,b,c^J(a,b)
def stage2(a,b,c):
    l,r=S(c)
    return a^l,b^r,c
def deposit(a,b,c):return stage2(*stage1(a,b,c))
def withdraw(a,b,c):return stage1(*stage2(a,b,c))
