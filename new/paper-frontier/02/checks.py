from itertools import product, combinations
import math, subprocess, pathlib, sys
from fractions import Fraction as Q
from collections import Counter
assert __debug__
def turn(a,b):
    return b ^ (a if (a & (((b&0x55)<<1)|((b&0xaa)>>1))).bit_count()%2 else 0)
def step(t,i):
    a,b=t[i:i+2]
    return t[:i]+(turn(a,b),a)+t[i+2:]
def close(x,arrows):
    queue=[x]
    seen={x}
    for s in queue:
        for v in arrows(s):
            if v not in seen:seen.add(v);queue.append(v)
    return queue
def group_orbit(t):
    k=len(t)
    i0=tuple(range(k))
    def moves(z):
        v,p=z
        for i in range(k-1):
            yield step(v,i),p[:i]+p[i:i+2][::-1]+p[i+2:]
    lifted=close((t,i0),moves)
    orbit={v for v,p in lifted}
    pure={v for v,p in lifted if p==i0}
    sizes=Counter()
    for i,a in enumerate(t):
        block=close(i,lambda j:[l for l,b in enumerate(t) if turn(t[j],b)!=b])
        sizes[('singleton',a) if len(block)==1 else ('block',min(block))]+=1
    assert len(orbit)*math.prod(math.factorial(x)for x in sizes.values())==math.factorial(k)*len(pure)
    return orbit
for k,r in ((4,4),(3,16)):
    todo=set(product(range(r),repeat=k));count=0
    while todo:
        todo-=group_orbit(min(todo));count+=1
    print('descent k, alphabet size, orbits',k,r,count)
states=close((1,1,2),lambda t:[step(t,i)for i in range(2)])
assert len(states)==8
start=(tuple(range(8)),(0,1,2))
def advance(z,i):
    p,s=z
    return tuple(states.index(step(states[t],i))for t in p),s[:i]+s[i:i+2][::-1]+s[i+2:]
G=close(start,lambda z:[advance(z,i)for i in range(2)])
assert (len(G),len({p for p,s in G}),sum(s==start[1]for p,s in G))==(144,24,24)
def test(p,anchor=1):
    return tuple(int(states[j][0]!=anchor)for j in p)
assert {sum(test(p))for p,s in G}=={5}
assert len(set(zip(*(test(p,2)for p,s in G))))==4
print('states',states)
def inspect(w):
    z=start
    seen=[test(z[0])]
    for i in w:
        z=advance(z,i)
        seen.append(test(z[0]))
    return z,seen
word=(0,0,1,0,0,1)
probes=(0,1,2,4)
for n in range(12):
    for w in product((0,1),repeat=n):
        (p,s),outs=inspect(w)
        if len(set(zip(*outs)))==8:
            assert s!=start[1] or n>=6
            assert (p,s)!=start
z,outs=inspect(word)
assert z[1]==start[1] and inspect(2*word)[0]==start
assert inspect((0,1,1)*2)[0]==z
rows=[outs[i] for i in probes]
assert len(set(zip(*rows)))==8
print('returns',z,'probes',rows)
def native():
    src=['model Orbit {','  port [a, b]','  compare = [[0,1],[1,0]]','}','c = other(a,b)']
    for j,t in enumerate(states):
        src.append('base'+str(j)+' = ['+', '.join(' abc'[k] for k in t)+']')
    def read(name,idx):
        items=[]
        for j in range(8):
            exp='base'+str(j)
            if idx:
                exp='braid('+exp+', '+str(list((word*2)[:idx]))+')'
            items.append('compare(a, '+exp+')')
        src.append('read '+name+' = ['+', '.join(items)+']')
    for i,k in enumerate(probes):read('t'+str(i),k)
    read('center',6)
    read('restored',12)
    for i in range(3):
        src.append('read bit'+str(i)+' = '+str([j>>i&1 for j in range(8)]))
    src += ['prove covers([t0,t1,t2,t3], [bit0,bit1,bit2])',
            'refute covers([t0,t1,t2], [bit0,bit1,bit2])',
            'refute covers([t0], center)',
            'prove covers(restored,t0)','prove covers(t0,restored)']
    return '\n'.join(src)+'\n'
if '--emit' in sys.argv:pathlib.Path('Orbit.obl').write_text(native())
assert pathlib.Path('Orbit.obl').read_text()==native()

def insertions(m,g,h):
    return sum(all((g if j==k else h)>>i&1 for j,i in enumerate(m))for k in range(4))%2
def basis(n):
    for i,j in product(range(n),repeat=2):
        if i!=j:yield (i,i,i,j),1<<j,1<<i
    for tri in combinations(range(n),3):
        for i in tri[:2]:
            yield (i,)+tri,1<<i,sum(1<<j for j in tri if j!=i)
    for quad in combinations(range(n),4):
        yield quad,1<<quad[0],sum(1<<j for j in quad[1:])
def rank(xs):
    pivots={}
    for x in xs:
        while x:
            b=x.bit_length()
            if b not in pivots:pivots[b]=x;break
            x^=pivots[b]
    return len(pivots)
for n in range(2,9):
    B=list(basis(n))
    r=rank(sum(insertions(m,g,h)<<i for i,(m,_,_)in enumerate(B)) for _,g,h in B)
    assert r==len(B)==n*(n-1)+2*math.comb(n,3)+math.comb(n,4)
    print('line gauges n, rank',n,r)
for F in [[(0,1,1,1)],[(0,1,1,1),(1,0,0,0)]]:
    print('axes and diagonal',[sum(insertions(m,g,h)for m in F)%2 for h,g in [(1,2),(2,1),(3,1)]])

N=512
s=list(map(int,subprocess.check_output(['git','show','ebea478a02a6784dce2297aaf19917e2d0de0818:new/entropy-geometric-frontier-20261228/cycle/winner.txt']).decode().strip()))
assert len(s)==N
f=[(-1)**sum(s[(i+d)%N]for d in (0,4,6,10))for i in range(N)]
assert sum(f)==0
for j in range(1,10):
    u=2**j
    assert any(sum(f[i::u])!=sum(f[i+u//2::u])for i in range(u//2))
for bias in (0,1,2):
    weights=[[2,1],[3,1],[6,2,3,1]][bias]
    M=[Q(sum(w*f[(j+i)%N]for i,w in enumerate(weights*(N//len(weights)))),sum(weights)*(N//len(weights))) for j in range(N)]
    for delta in (1,2,4,256):
        gain=sum((x-y)**2/4 for x,y in zip(M,M[delta:]+M[:delta]))/N
        assert (gain==0)==(delta%len(weights)==0)
        print('phase period, delay difference, disk gain / (pi*a)',len(weights),delta,gain)
m=20;r=.5
exp=math.exp;log=math.log
def hb(q):return -q*log(q)-(1-q)*math.log1p(-q)
lam=1/(1+exp(-2*r));mu=1-lam
b=exp(hb(mu)/2-lam*m)
d=m+log(lam)/2
lo=d;hi=m
for i in range(70):
    w=(lo+hi)/2
    P=math.prod(1-w*(1-exp(-v))/v for v in [m,m+r])/4
    if d+hb(P)>w:lo=w
    else:hi=w
print('floating point m=20 r=.5 carry gap, K gap',w-d,b*log(2)+mu*math.log1p(b))
assert w-d>.0006 and b*log(2)+mu*math.log1p(b)<6e-7

# Pure fourth powers on the ternary alphabet, one alternating sum.
def fourth(x,i):
    x=list(x)
    for _ in range(4):
        a,b=x[i:i+2]
        x[i:i+2]=[(2*a-b)%3,a]
    return tuple(x)
for k in (3,5,7,9):
    seed=(1,1)+(0,)*(k-2)
    O=close(seed,lambda v:[fourth(v,i)for i in range(k-1)])
    assert len(O)==3**(k-1)-1
    assert all(any(x) and (sum(x[::2])-sum(x[1::2]))%3==0 for x in O)
    # dual rows are represented modulo the alternating sum. Normalize the last coefficient to zero.
    def dual(x,i):
        y=list(x)
        u,v=y[i:i+2]
        y[i:i+2]=[(2*u+v)%3,(-u)%3]
        return tuple((v-(-1)**j*y[-1])%3 for j,v in enumerate(y))
    R=close((1,)+(0,)*(k-1),lambda v:[dual(v,i)for i in range(k-1)])
    assert len(R)==len(O) and all(x[-1]==0 and any(x) for x in R)
    assert len({tuple(j==v for j in x[:-1]for v in [1,2]) for x in O})==len(O)
    print('odd k, pure states, dual rows',k,len(O),len(R))

# Adversarial densities on a circle. Each input is a narrow uniform arc
# plus uniform background. Compare K1b and K1c against exact integrals.
def ent(d):return -d*math.log(d) if d else 0.
def uniform_mix(a,p):
    return a*ent(p+(1-p)/a)+(1-a)*ent(p)
def primitive(x):return x*x*(.25-.5*math.log(x)) if x else 0.
def sumh(a,p,b,q):
    if a<b:return sumh(b,q,a,p)
    w=(1-p)*(1-q);low=1-w;high=low+w/a
    return ((a-b)*ent(high)+(1-a-b)*ent(low)
            +2*b*(primitive(high)-primitive(low))/(high-low))
fixtures=list(product([.25,.05,.01,.0001,1e-7],[0,.001,.01,.25,.7]))
for (a,p),(b,q) in product(fixtures,repeat=2):
    x,y=uniform_mix(a,p),uniform_mix(b,q)
    h=sumh(a,p,b,q);m=-max(x,y);r=abs(x-y)
    S=max(x,y)+.5*math.log1p(math.exp(-2*r))
    assert max(x,y)-1e-10<=h<=1e-10
    assert S-h<=12*math.exp(-m)+1e-10
    if x==y:assert S-h<=(1+1024*m*(1+m))*math.exp(-2*m)+1e-10
print('floating point uniform plus arc pairs',len(fixtures)**2)
