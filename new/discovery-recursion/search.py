import itertools,sys,time
n=int(sys.argv[1]);b=3*n-1
A=[([x,y,z,w],[x|y]) for x,y,z,w in itertools.product(range(2),repeat=4) if (x|y)==z&(1^w)]
for i in range(2,n):
 A=[(X+[t,q,r],H+[g]) for X,H in A for t,q,r in itertools.product(range(2),repeat=3) if (g:=((H[-1]^X[-1])|t))==(H[-1]^q)&(1^r)]
A=[X+[v]+H for X,H in A for v in range(2)]
print(b,len(A),flush=True)
def pack(z):return sum(x<<j for j,x in enumerate(z))
L=[pack(s) for s in zip(*A)]
def span(L):
 S=[0]
 for x in L:S+=[y^x for y in S]
 return S
def solve(L):
 D={}
 for i,x in enumerate(L):
    a=1<<i
    while x:
        b=x.bit_length()
        if b not in D:D[b]=x,a;break
        y,h=D[b];x^=y;a^=h
 def reduce(x):
    m=0
    for b,(y,h) in sorted(D.items(),reverse=True):
        if x>>(b-1)&1:x^=y;m^=h
    return x,m
 return reduce
reduce=solve(L[:b]);W=span(L[b:]);goal=(1<<len(A))-2
# cross difference = H_last*T + H2*S + B(u,T) + B(v,S) + S*T, with S,T arbitrary row differences
# T must have v terminal bit to get G*v; S must equal r+v modulo ... account symplectic normalization
def find():
 G=1<<(n-2)
 M=span(L[:b]); red={}; R=[]
 for i,x in enumerate(L):
    R.append([reduce(x&y)[0] for y in L])
 R=[span(r[:b]) for r in R]
 goal1=reduce(goal)[0]
 for t in range(1<<(b-1),1<<b):
    T=[r[t] for r in R]
    for s in range(1,1<<(b-1)):
        S=[r[s] for r in R]
        rem,m=solve(T+S)(goal1)
        if rem:continue
        x=m&((1<<len(L))-1);y=m>>len(L)
        def at(x):return M[x&((1<<b)-1)]^W[x>>b]
        rem,p=reduce(goal^(at(x)&M[t])^(at(y)&M[s]))
        assert not rem
        print(s,t,x,y,p);return
find()
