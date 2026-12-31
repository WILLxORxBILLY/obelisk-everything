"""Report 12. Finite audit of capacity rounding and an involution on prefix words."""
from pathlib import Path
from collections import Counter
from itertools import product
import json,sys
here=Path(__file__).resolve().parent

def route(h,E,b,D,mode):
    N=1<<h
    T=N>>b
    t='0'*b
    def size(x):return N>>len(x)
    def lo(x):return int(x or '0',2)*size(x)
    def bits(i):return format(i,'0%db'%h)
    # Exact counts are an independent source for the finite test estimates.
    cnt=Counter(bits(i)[:j] for i in E for j in range(h+1))
    cap={}
    est={}
    for j in range(h+1):
        for i in range(1<<j):
            x=format(i,'0%db'%j) if j else ''
            n=size(x)
            d=cnt[x]*D
            a=(d//n if mode==0 else min(D,d//n+1) if j%2 else max(0,(d+n-1)//n-1))
            assert abs(a*n-d)<=n
            est[x]=a
            cap[x]=cnt[x] if j==h else min(n,n*(a+2*(h-j)+1)//D)
    for x,u in cap.items():
        assert cnt[x]<=u<=size(x)
        if len(x)<h:assert cap[x+'0']+cap[x+'1']<=u
    assert cap['']<=T
    def weight(x,free):return size(x)-cap[x] if free else cap[x]
    def select(x,j,free):
        if j<0 or j>=weight(x,free):return None
        while len(x)<h:
            a=weight(x+'0',free)
            if j<a:x+='0'
            else:
                j-=a
                x+='1'
            if j>=weight(x,free):
                assert not free
                return None
        return int(x,2)
    def index(x,w,free):
        j=0
        for bit in bits(w)[len(x):]:
            if bit=='1':j+=weight(x+'0',free)
            x+=bit
        return j
    def move(i):
        if i>=T:
            if cap[bits(i)]==0:return i
            j=index('',i,False)-cap[t]
            assert 0<=j<T-cap[t]
            return select(t,j,True)
        j=index(t,i,True)
        if select(t,j,True)!=i:return i
        other=select('',j+cap[t],False)
        return i if other is None else other
    perm=[move(i) for i in range(N)]
    assert all(perm[perm[i]]==i and (i not in E or perm[i]<T) for i in range(N))
    assert sum(i!=v for i,v in enumerate(perm))==2*sum(i>=T for i in E)
    for i in E:assert select('',index('',i,False),False)==i
    for j in range(T-cap[t]):
        y=select(t,j,True)
        assert y not in E and index(t,y,True)==j
    rawBad=[x for x in cap if len(x)<h and
       sum(est[x+d]*size(x+d)//D for d in '01')>est[x]*size(x)//D]
    table=[[x,cnt[x],est[x],cap[x],size(x)-cap[x]] for x in cap if len(x)<=4]
    moved=[[x,perm[x],index('',x,False),index('',x,False)-cap[t]] for x in sorted(E) if x>=T]
    return dict(n=h,b=b,D=D,mode=mode,actual=len(E),root=cap[''],target=T,inside=cnt[t],
       insideBound=cap[t],reserved=T-cap[t],moves=moved,tree=table,permutation=perm,
       unguardedFailures=len(rawBad),rawExample=next(([x,est[x],est[x+'0'],est[x+'1']]
       for x in rawBad),None))
def main():
    d=json.loads((here/'grid.json').read_text())
    E={int(x,4) for x in d['U']}
    rows=[route(10,E,2,D,m) for D in (160,256,512,1024) for m in range(2)]
    for a in rows:
        print('D mode |E| root reserve swaps unguardedFailures',a['D'],a['mode'],a['actual'],
             a['root'],a['reserved'],len(a['moves']),a['unguardedFailures'])
    assert rows[1]['unguardedFailures']>0
    total=0
    for mask in range(256):
        if mask.bit_count()>4:continue
        for m in range(2):
            route(3,{i for i in range(8) if mask>>i&1},1,96,m)
            total+=1
    print('8-point support audits',total)
    # Rounding can hide a one-slot shortage when the parent is rounded down
    # and the child is rounded up. Here all true counts are integers.
    test=0
    for D in (5,8,13):
        for h in range(1,6):
            N=1<<h
            def domain(N,i):
                return [a for a in range(D+1) if abs(a*N-i*D)<=N]
            for x,y in product(range(N//2+1),repeat=2):
                for a,b,c in product(domain(N,x+y),domain(N//2,x),domain(N//2,y)):
                    def charge(m,l,z):return min(m,m*(z+2*l+1)//D)
                    assert charge(N,h,a)>=charge(N//2,h-1,b)+charge(N//2,h-1,c)>=x+y
                    test+=1
    path=here/'route.json'
    data=json.dumps(rows,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(data)
    assert data==path.read_text()
    print('PASS',test,'local rounding tests and',len(rows)*1024,'involution checks.')
if __name__=='__main__':main()
