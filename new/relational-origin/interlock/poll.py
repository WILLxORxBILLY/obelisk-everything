"""A passing trace must rule out every evolving unpaid path.
Positive labels require a pass on quiescent input. False gets a retry."""
from core import *
from functools import lru_cache
from itertools import product,permutations,combinations

def solve(d,e,z):
    # variable = d = r-s. Advances +1 at either write.
    def col(i):
        k=z+i if e else z-i
        return d['rows'][k%7]
    yes=sum(1<<i for i in P if (i in (1,6))==bool(e))
    no=127^yes
    U=[sum(1<<i for i in P if hit(col(i),j))for j in P]
    def expand(m):
        for _ in P:m|=((m<<1)|(m>>6))&no
        return m
    def step(a,b,t,j):
        v=U[j] if t else 127^U[j]
        return a&v, expand(b&v)
    @lru_cache(None)
    def tree(a,b,h,drift):
        if not a:return (0,0,0)
        if not b:return (0,0,1)
        if h==0:return None
        best=None
        for j in P:
            u=[]
            for t in range(2):
                aa,bb=step(a,b,t,j)
                u.append(tree(aa,bb if drift else b&(U[j] if t else 127^U[j]),h-1,drift))
            if all(u):
                x,y=u
                v=(1+max(x[0],y[0]),a.bit_count()+x[1]+y[1],[j,x[2],y[2]])
                if best is None or v[:2]<best[:2]:best=v
        return best
    def opt(drift):
        for h in range(1,9):
            a=tree(yes,no,h,drift)
            if a:return a
    def collide(js):
        # Greedy earliest compatible stream among ungranted phases.
        for i in bits(yes):
            for k in bits(no):
                l=k;seq=[]
                for j in js:
                    while hit(no,l) and hit(col(l)^col(i),j):l=(l+1)%7
                    if not hit(no,l):break
                    seq.append(l)
                else:return [i,seq]
    safe=None;bad=None;panel=None
    for h in range(1,8):
        for js in product(P,repeat=h):
            if any(all(not hit(col(i)^col(k),j)for j in js)for i in bits(yes)for k in bits(no)):continue
            panel=panel or js
            v=collide(js)
            if v:bad=bad or [js,*v]
            else:safe=safe or js
        if safe:break
    static=opt(False);live=opt(True)
    return dict(static=static,live=live,panel=panel,safe=safe,bad=bad,U=U)
if __name__=='__main__':
    results={}
    for k,d in json.load(open('pair.json')).items():
        results[k]=[[solve(d,e,i)for i in P]for e in range(2)]
        for e,D in enumerate(results[k]):
            print(k,e,D[0])
            print(Counter((r['static'][0],*r['live'][:2],len(r['panel']),len(r['safe']),bool(r['bad']))for r in D))
    save('poll.json',json.dumps(results,separators=(',',':'))+'\n')
