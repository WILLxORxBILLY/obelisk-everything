"""Check the adaptive certificate with one unresolved bit, in the Boolean question model."""
from study import rank,save,dot
from math import comb
def schedule(d):
    n=1<<d
    U=(1<<n)-1
    b=n//2
    M=[sum(1<<x for x in range(n) if x&k==k)for k in range(n)]
    assert rank(M)==n
    def price(A):
        return sum(i.bit_count()for i in A)
    full=price(range(1,n))
    entries=[]
    for label in range(b):
        prefix=M[1:b]
        corrected=[M[k+b]^(M[b] if label&k==k else 0) for k in range(1,b)]
        rows=[U]+prefix+corrected
        diff=(1<<label)|(1<<(label+b))
        assert all(not dot(x,diff) for x in rows) and rank(rows)==n-1
        assert price(list(range(1,b))+list(range(b+1,n)))==full-1
        entries.append(corrected)
    assert full==sum(comb(d,i)*i for i in range(d+1))==d*n//2
    ans=dict(d=d,promised=d,adaptive=n-2,fixed=n-1,identify=n-1,independentAND=[d,full-1,full],maxAND=d)
    if d<=4:
        # Interpret every odd word, including adversarial high-weight aliases.
        code={tuple(dot(1<<j,t) for t in M[1:b]):j for j in range(b)}
        accepts=0
        for s in range(1,1<<n):
            if not s.bit_count()%2:continue
            j=code.get(tuple(dot(s,t)for t in M[1:b]))
            ok=j is not None and not any(dot(s,t)for t in entries[j])
            assert ok==(s.bit_count()==1)
            accepts+=ok
        assert accepts==n
        ans['cases']=1<<(n-1)
    print('Pair-label dimension',d,'all',b,'accepting directions verified / AND totals',ans['independentAND'])
    return ans
if __name__=='__main__':save('costs',[schedule(d) for d in (2,3,4,6,8)])
