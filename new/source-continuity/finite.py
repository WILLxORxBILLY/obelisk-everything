"""Independent finite audits. Only binary incidence and parity enter the proofs."""
from make import *
def rank(V):
    a={}
    for v in V:
        while v:
            i=v.bit_length()
            if i not in a:a[i]=v;break
            v^=a[i]
    return len(a)
def stepgram(M,i):
    n=len(M);f=[1<<a for a in range(n)]
    f[i],f[i+1]=f[i]^f[i+1],f[i]
    return tuple(gram(M,f))
def allgram(n):
    pairs=list(combinations(range(n),2))
    for k in range(1<<len(pairs)):
        M=[0]*n
        for j,(a,b) in enumerate(pairs):
            if k>>j&1:M[a]|=1<<b;M[b]|=1<<a
        yield tuple(M)
def audit(n):
    passed=amb=overlap=bad=0
    for M in allgram(n):
        ops=[i for i in range(n-1) if M[i]>>(i+1)&1]
        values=[stepgram(M,i) for i in ops]
        for (i,x),(j,y) in combinations(zip(ops,values),2):
            if j==i+1:assert x!=y;overlap+=1
        if rank(M)!=n:
            bad+=int(len(values)>len(set(values)) and any(x!=M and values.count(x)>1 for x in values))
            continue
        passed+=1
        for i,x in zip(ops,values):assert (x==M)==(M[i]==1<<(i+1) and M[i+1]==1<<i)
        assert len([x for x in values if x!=M])==len(set(values)-{M})
        amb+=int(len(values)>len(set(values)))
    return dict(n=n,total=1<<(n*(n-1)//2),nonsingular=passed,ambiguous=amb,overlap=overlap,singular_changed=bad)
def formula(h,k):
    return sum(math.comb(h,i) for i in range(k%2,min(k,h)+1,2))
def clock(h,maxn):
    # Counts on individual planes are not observed. Enumerate all interleavings.
    D={((0,)*h,0)};r=[]
    for n in range(maxn+1):
        A=defaultdict(set)
        for resid,p in D:A[resid].add(p)
        for z,v in A.items():
            k=(n-sum(z))//3
            assert len(v)==formula(h,k)
            assert all((p^sum((a&1)<<j for j,a in enumerate(z))).bit_count()<=k for p in v)
        r.append([n,len(A),len(D)])
        D={(tuple((a+(i==j))%3 for j,a in enumerate(z)),p^(1<<i))for z,p in D for i in range(h)}
    return r
def orbit(M):
    n=len(M);x=tuple(1<<i for i in range(n))
    queue=[(x,x)];seen=set(queue);gen=set()
    for z,p in queue:
        for i in range(n-1):
            if hit(M,*z[i:i+2]):
                gen.add(i);a=(step(z,i),sw(p,i))
                if a not in seen:seen.add(a);queue.append(a)
    # factorials of interval components
    q=1;k=1
    for i in range(n):
        if i in gen:k+=1
        else:q*=math.factorial(k);k=1
    counts=Counter(a for a,b in seen)
    assert set(counts.values())=={q}
    return len(queue)
def signed():
    # i^k X^a Y^b in the anti-commuting involution plane
    def mul(x,y):
        a,b,k=x;d,e,l=y
        return a^d,b^e,(k+l+2*b*d)%4
    def neg(x):return mul((0,0,2),x)
    def act(x,y):return mul((0,0,1),mul(x,y))
    for i,j in product([0,2],repeat=2):
        a,b=(1,0,i),(0,1,j);x,y=a,b
        for t in range(3):
            # Two stationary inverse-quarter turns.
            z=neg(act(y,x));w=neg(act(z,y))
            assert (z,w)==(act(x,y),x)
            x,y=z,w
        assert (x,y)==(a,b)
    return 4
def costs():
    # Full stationary/route microprograms on a positive pair, arbitrary ordering.
    D={(0,0):{(1,2)}}
    for w in range(10):
        for s in range(10):
            if w==s==0:continue
            d=set()
            if w:
                for a,b in D[w-1,s]:d.update({(a^b,b),(a,a^b)})
            if s:
                for a,b in D[w,s-1]:d.add((b,a))
            assert ((3,1) in d)==(w>0 and (w+s)%2==0)
            D[w,s]=d
    # Track physical index alone, conventional route or stationary writes.
    word=[0,1,1,1,0,0]
    buckets=[[] for i in range(7)]
    for mask in range(64):
        p=(0,1,2);z=(1,2,6);t=[]
        for j,i in enumerate(word):
            a,b=z[i:i+2]
            assert hit(B[4],a,b)
            if mask>>j&1:
                v=a^b
                assert hit(B[4],v,b)
                z=z[:i]+(v,v^b)+z[i+2:]
            else:
                p=sw(p,i)
                z=step(z,i)
            t.append(dict(p=p,g=z))
        assert z==(1,2,6)
        buckets[mask.bit_count()].append(dict(mask=mask,trace=[dict(p=[0,1,2],g=z),*t],word=word))
    assert [v['trace'][-1]['p'] for v in buckets[1][:2]]==[(0,2,1),(1,0,2)]
    print('turns 6..12, no padding, distinct routings', [len({v['trace'][-1]['p'] for v in a}) for a in buckets])
    Path('data/tariff.json').write_text(json.dumps(buckets,separators=(',',':'))+'\n')
def main():
    costs()
    a=[audit(n) for n in range(2,7)]
    assert a[2]['ambiguous']==1 and a[2]['singular_changed']==3
    q=[sum(orbit(g) for g in allgram(n)) for n in range(2,5)]
    for k,v in json.load(open('data/paths.json')).items():
        if k=='Twins':continue
        for row in v['rows']:
            for z,t in zip(row['trace'],row['trace'][1:]):
                M=z['B']
                assert rank(M)==len(M)
                assert M!=t['B']
                assert sum(list(stepgram(M,i))==t['B'] for i in range(len(M)-1) if M[i]>>(i+1)&1)==1
    r=[clock(h,21) for h in range(1,6)]
    print('Gram census',a);print('lift states by length 2..4',q,'signed choices',signed())
    print('all clock fibres through 21 adjacent hits for 1..5 isolated pairs')
    Path('data/census.json').write_text(json.dumps(dict(gram=a,orbits=q,clock=r,signed=signed()),indent=1)+'\n')
if __name__=='__main__':main()
