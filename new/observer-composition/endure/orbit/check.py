"""Maximal prior quotient after one unknown positive hit."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"reach"))
from shapes import V,A,P,O,roots,idx,act,Counter,defaultdict,R
def sign(M,x):
    e=x.bit_count()
    for i in R:
        if x>>i&1:e+=(M[i]&x&((1<<i)-1)).bit_count()
    return e&1
def dual(M):
    return next(a for a in range(256) if all((a&b).bit_count()&1 for b in M))
def quality(M):return sign(M,255),sign(M,dual(M))
Q=list(map(quality,V))
class UF:
    def __init__(self,n):self.b=list(range(n))
    def __call__(self,i):
        while self.b[i]!=i:self.b[i]=self.b[self.b[i]];i=self.b[i]
        return i
    def glue(self,l):
        if l:
            a=self(l[0])
            for i in l[1:]:self.b[self(i)]=a
def solve(key,cut):
    d=UF(len(V))
    for v,M in enumerate(V):
        r=defaultdict(list)
        for (i,j),k in P[v].items():
            if O[k][2] not in cut:continue
            for t in key(i,j):
                r[t].append(O[k][2])
        for l in r.values():d.glue(l)
    return [d(i)for i in sorted(cut)]
def witnesses():
    from shapes import E,gram,step,parse
    for x,w,t in [((2,3,4,8,16,32,64,128),'10 01',(0,0)),
                  ((1,2,4,8,17,34,64,128),'15 04',(1,1)),
                  ((17,34,4,8,16,32,64,128),'40 51',(1,1))]:
        assert quality(gram(x))==t
        for i,j in parse(w):
            assert gram(x)[i]>>j&1
            x=step(x,i,j)
        assert x==E
        print('reaches E',w,'prior bits',t)
def main():
    assert len(V)==1242 and sum(map(len,P))==33486
    d={r:0 for r in roots};q=list(roots)
    for x in q:
        for k in P[x].values():
            y=O[k][2]
            if y not in d:d[y]=d[x]+1;q.append(y)
    assert len(d)==1242
    keys=[('none',lambda i,j:[()]),('either',lambda i,j:[i,j]),('unordered',lambda i,j:[tuple(sorted([i,j]))]),('actor',lambda i,j:[i]),('recipient',lambda i,j:[j]),('directed',lambda i,j:[(i,j)])]
    print('depth shapes',*(s for s,k in keys))
    for h,expected in [(0,[2,2,2,2,2,2]),(1,[2,2,2,3,3,5]),(2,[1,1,2,3,3,36]),(3,[1,1,1,2,2,175]),(8,[1,1,1,2,2,1242])]:
        cut={v for v in d if d[v]<=h}
        domains=[solve(k,cut) for _,k in keys]
        sizes=[len(set(z))for z in domains]
        assert sizes==expected
        print(h,len(cut),*sizes)
        if h>=3:
            for l in range(2):
                assert len(set(zip(domains[l+3],(Q[v][l]for v in sorted(cut)))))==2
    print('joint distribution',sorted(Counter(Q).items()))
    assert Counter(Q)=={(0,0):482,(1,0):386,(0,1):189,(1,1):185}
    local=Counter()
    for v,M in enumerate(V):
        q0,q1=Q[v];s,t=set(),set()
        D=dual(M)
        Y=[next(x for x in range(1,256)if all(((x&M[a]).bit_count()%2)==int(a==j)for a in R))for j in R]
        for (i,j),k in P[v].items():
            u,r=Q[O[k][2]]
            assert u==q0^1^(M[i].bit_count()&1)
            assert r==sign(M,D^Y[j])
            s.add(u);t.add(r)
        local[len(s),len(t)]+=1
        if len(s)==len(t)==1:assert (next(iter(s)),next(iter(t)))==Q[v]
        if v in roots:assert s==t=={0}
    print('numbers of distinct old values',sorted(local.items()))
    assert local=={(2,2):1141,(2,1):72,(1,2):20,(1,1):9}
    witnesses()
if __name__=='__main__':main()
