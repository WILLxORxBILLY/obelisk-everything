"""Exact decision problems with causal prefixes. All bitsets index actual histories."""
from gate import *
from functools import lru_cache
def coded(bits):return sum(b<<i for i,b in enumerate(bits))
R=(1,2,4,8,9)
forms={(k,r):coded((r&v['mask'][k]).bit_count()%2 for v in W)for k,r in it.product(range(1,8),R)}
NEG=coded(v['p']for v in W)
def split(n,sign=False,reuse=False):
    # U and T are two raw source answers with unknown masks. A clean logical
    # response is either independent or a direct XOR which consumes one of them.
    # Free choice of complement. Fixed housekeeping probes never split the word.
    known={k:coded(B(v['g'][k],2)!=B(v['g'][k],13) for v in W)for k in (1,3,5,7)}
    @lru_cache(None)
    def solve(g,last,b,u,t):
        if (not sign and g.bit_count()<=1)or (sign and g&NEG in (0,g)):
            return ['return',u,t] if b>=u+t else None
        if b<=0 or (not sign and g.bit_count()>1<<b):return None
        queries=[]
        if t: queries.extend((k,9,0,1)for k in known)
        if u: queries.extend((k,8,1,0)for k in known if g&known[k]==g)
        queries.extend((k,r,0,0)for k,r in forms if not reuse or r!=9 or k%2==0)
        for k,r,i,j in queries:
            if k<last:continue
            a=g&forms[k,r]
            if not a or a==g:continue
            l=solve(a,k,b-1,u-i,t-j)
            if l is None:continue
            z=solve(g-a,k,b-1,u-i,t-j)
            if z is not None:return [k,r,'u' if i else 't' if j else '-',l,z]
    for b in range(12):
        witness=solve((1<<n)-1,1,b,int(reuse),int(reuse))
        if witness is not None:return b,witness
    raise AssertionError
def cover(n,sign=False,joint=False):
    # 67 layouts have the same numbered H residents outside slots 2 and 3.
    # Other constant probes can contribute at most the single universal tag column.
    models=[L[1],L[6]]
    qs=[(k,'H'+str(i))for k in range(1,8)for i in range(4)]
    qs+=[(k,j)for k in range(1,8)for j in ([1,4,2,3] if joint else [4])]
    if joint:qs.append((0,'tag'))
    rows=[]
    for a in models:
        cols=[]
        for k,j in qs:
            if not k:col=((1<<n)-1)*int(a['tag']=='E')
            else:
                v=a['final'][j]if type(j)==int else H[int(j[1:])]
                col=coded(B(w['g'][k],v)for w in W[:n])
            cols.append(col)
        rows.append([coded((v>>i)&1 for v in cols)for i in range(n)])
    C=set()
    for row in rows:
        for i,j in it.combinations(range(n),2):
            if not sign or W[i]['p']!=W[j]['p']:C.add(row[i]^row[j])
    if joint:
        C.update(i^j for i,j in zip(*rows))
    # Every pair must be separated. Remove supersets then branch on a small remaining edge.
    A=[]
    for z in sorted(C,key=lambda v:(v.bit_count(),v)):
        if all(z&p!=p for p in A):A.append(z)
    @lru_cache(None)
    def run(T,b):
        if not T:return ()
        if b==0:return None
        # Packing bound, plus prefer columns with large coverage.
        seen=0;lb=0
        for e in T:
            if not e&seen:seen|=e;lb+=1
        if lb>b:return None
        opts=[j for j in range(len(qs)) if T[0]>>j&1]
        for j in sorted(opts,key=lambda j:-sum((e>>j)&1 for e in T)):
            old=run(tuple(e for e in T if not e>>j&1),b-1)
            if old is not None:return (j,)+old
    for b in range(12):
        root=run(tuple(A),b)
        if root is not None:
            assert all(any(e>>j&1 for j in root)for e in C)
            return dict(d=b,witness=[qs[j]for j in root],constraints=len(C),minimal=len(A),states=run.cache_info().currsize)
    raise AssertionError
def verify44():
    # Six adaptive questions. The first is obtained by consuming t at cut one.
    n,tree=split(44)
    assert n==6 and tree[:2]==[1,1]
    panel=[(1,1),(2,8),(3,2),(4,1),(4,4),(5,2),(6,8),(7,1)]
    fixed=set();paths=set()
    for w in W:
        g=w['g']
        def ans(k,r):
            if r==9:bit=B(g[k],16)
            else:bit=B(g[k],H[r.bit_length()-1])^(k&1)^int(r in [1,4])
            assert bit==(w['mask'][k]&r).bit_count()%2
            return bit
        fixed.add(tuple(ans(*a)for a in panel))
        v=tree;path=[]
        while v[0]!='return':
            t=ans(*v[:2]);path.append(t);v=v[3 if t else 4]
        paths.add(tuple(path))
        for a,z in it.product(L,Z0):
            bank=layout(a,z);u,t,*_=read(bank,z)
            assert (1^t^B(g[1]^z,16))==ans(1,1)
            for k,r in panel:
                j=r.bit_length()-1
                assert (B(g[k]^(z if k&1 else 0),H[j]^z)^(k&1)^int(j in [0,2]))==ans(k,r)
    assert len(fixed)==len(paths)==44
    return panel
def run():
    out={}
    for n in (16,44):
        for sign in [True,False]:
            key=str(n)+('sign'if sign else 'word')
            b,T=split(n,sign)
            fixed=cover(n,sign)
            print(key,b,fixed['d'])
            assert (b,fixed['d'])=={(16,False):(4,4),(16,True):(2,2),(44,False):(6,8),(44,True):(5,6)}[n,sign]
            out[key]=dict(depth=b,tree=T,fixed=fixed)
        b,T=split(n,reuse=True)
        assert b==(4 if n==16 else 7)
        print('clean bit conversions',n,b)
        out[str(n)+'conversion']=dict(depth=b,tree=T)
    C=cover(44,joint=True)
    assert C['d']==9
    print('two-layout joint fixed obstruction',C)
    out['obstruction']=C
    out['implemented']=verify44()
    save('optimum',out)
if __name__=='__main__':run()
