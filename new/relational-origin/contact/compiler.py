"""Fixed lists of signed calls. F18 updates one current recipient on a positive hit.
Initial generators 0=A, 1..n=R, n+1=T. All non-source generators commute.
A formal sign is an affine mask in the arbitrary central squares and one constant."""
from itertools import product
from collections import Counter
def centered(x):return (x+1)%3-1
def spectrum(values):
    a=values[:];s=1
    while s<len(a):
        for j in range(0,len(a),2*s):
            for k in range(j,j+s):
                a[k],a[k+s]=centered(-a[k]-a[k+s]),centered(a[k+s]-a[k])
        s*=2
    return a
def walk(nodes):
    remaining=set(nodes)-{0};q=[0]
    while remaining:
        v=min(remaining,key=lambda x:((x^q[-1]).bit_count(),x))
        q.append(v);remaining.remove(v)
    return q
def letters(mask):return [i+1 for i in range(mask.bit_length())if mask>>i&1]
def translate(g,dense=False):
    # A acts by 1-z. A leaf acts by chi_i*z. Suffixes of A give characters.
    assert not g[0]
    a=spectrum(g)
    vs=([i^(i>>1) for i in range(len(g))]if dense else walk(i for i,x in enumerate(a)if x))
    layers=[[],[]];s=0
    for v in vs:
        u=centered(s+a[v])
        for i,t in enumerate((1,-1)):
            if (s==t)!=(u==t):layers[i].append(v)
        s=u
    assert not s
    w=[]
    for track in (layers[0][::-1],layers[1]):
        old=0
        for v in track:w.extend(letters(old^v));w.append(0);old=v
        w.extend(letters(old))
    return w
def fixed(f,forward=False,dense=False):
    assert set(f)<={0,1} and not (len(f)&(len(f)-1))
    n=len(f).bit_length()-1;t=n+1
    if len(set(f))==1:return [(0,t,0)]*f[0]
    w=[(i,t,0)for i in translate([x-f[0]for x in f],dense)]
    return [(0,t,0)]*(1-f[0])+w*4+[(0,t,int(not f[0]))]+reverse(w*4) if not forward else (
        [(0,t,0)]*(1-f[0])+w*4+[(0,t,0)]*(1 if f[0]else 3)+w*8)
def reverse(w):return [(b,c,1-i)for b,c,i in w[::-1]]
def path(n):
    w=[p for i in range(n)for p in [(i+1,i,0),(i,i+1,1)]]
    return w+[(n,n+1,n%2)]+reverse(w)
def short(n):
    assert n>=1
    # Last relay. The first multiplication is A or its inverse, set to A^-1.
    # After R -> R A^-1, T -> T (R A^-1)^-1, restore R, then T -> T R.
    pre=path(n-1)[:2*n-2];w=(n-1,n,n%2)
    return pre+[w,(n,n+1,1),(*w[:2],1-w[2]),(n,n+1,0)]+reverse(pre)
def normal(k,hot):
    unit=1<<k
    def cross(x,y):
        return (((x&hot).bit_count()&y)^((y&hot).bit_count()&x))&1
    def mul(y,x,rev):
        sign=(y&x)&(unit-1)
        if (x&1)and (y&hot).bit_count()%2:sign^=unit
        if rev:
            sign^=x&(unit-1)
            if x&1 and (x&hot).bit_count()%2:sign^=unit
        return (y^x)^(sign<<k)
    def turn(v,i,j,rev):
        x=v[i];y=v[j]
        if cross(x,y):
            v[j]=mul(y,x,rev)
            return 1
        return 0
    return mul,cross,turn

def check(f,w,debug=False):
    n=len(f).bit_length()-1;t=n+1;cost=Counter()
    for hot in range(2*len(f)):
        mul,h,turn=normal(t+1,hot*2)
        v=[1<<i for i in range(t+1)];want=v.copy()
        if hot>>n and f[hot%(1<<n)]:want[t]=mul(v[t],v[0],0)
        hits=0
        for i,j,e in w:hits+=turn(v,i,j,e)
        assert v==want,(hot,n,f,v,want,len(w))
        cost[hits]+=1
    return cost

def all_functions():
    for n in range(4):
        N=1<<n;count=0;longest=0
        for table in range(1<<N):
            f=[table>>i&1 for i in range(N)]
            for forward in (False,True):
                w=fixed(f,forward);check(f,w)
                assert sum(i==0 for i,j,e in w)>=sum(bool(c) for c in spectrum(f))
                longest=max(longest,len(w));count+=2*N
        print('leaves',n,'functions',1<<N,'signed symbolic cases',count,'longest compiled list',longest)
    # Verify the two-layer projection on all four-variable tables.
    for mask in range(1<<16):
        g=[(mask>>i&1)-(mask&1)for i in range(16)]
        w=translate(g);c=[0]*16;s=0;d=1
        for i in w[::-1]:
            if i:s^=1<<(i-1)
            else:c[s]=centered(c[s]+d);d=-d
        assert not s and d==1 and c==spectrum(g)
    print('four leaves, 65536 tables, each complete translation verified')
    for n in range(1,13):
        f=[0]*((1<<n)-1)+[1];a=fixed(f,dense=True)
        assert sum(bool(x)for x in spectrum(f))==1<<n
        for w in (path(n),short(n)):check(f,w)
        if n<=7:check(f,a)
        print('AND',n,'fixed lower',2*(1<<n)-1,'compiled',len(a),'one target offer',len(path(n)),'two offers',len(short(n)))
if __name__=='__main__':all_functions()

def toggle(i,t):
    return [(i,t,1),(0,t,0),(i,t,0),(0,t,1),(i,t,1)]
def reuse():
    for n in (1,2,3,4,5,6):
        t=n+1
        for mask in range(1<<n):
            word=sum((toggle(i,t)for i in letters(mask)),[])
            for hot in range(1<<n):
                mul,h,turn=normal(t+1,hot*2+(1<<t))
                pair=[1<<t,mul(1<<t,1,0)]
                for b in (0,1):
                    v=[1<<i for i in range(t)]+[pair[b]]
                    for p in word:turn(v,*p)
                    assert v[t]==pair[b^((hot&mask).bit_count()%2)]
        print('two-start linear toggles',n,'signed cases',2*4**n)
if __name__=='__main__':reuse()
