"""Exact binary elimination. All column masks have row 0 at the low bit."""
import sys, pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from model import *
from itertools import product
class Span:
    def __init__(self,cols=()):
        self.d={};self.cols=[]
        for x in cols:self.add(x)
    def __len__(self):return len(self.cols)
    def reduce(self,v):
        m=0
        for k in sorted(self.d,reverse=True):
            if v>>k&1:
                a,b=self.d[k];v^=a;m^=b
        return v,m
    def add(self,v):
        a,m=self.reduce(v)
        if not a:return False
        self.d[a.bit_length()-1]=(a,m^(1<<len(self)))
        self.cols.append(v)
        return True
    def get(self,v):
        a,m=self.reduce(v)
        assert not a
        return m
def rank(C):return len(Span(C))
def col(xs):return sum(int(x)<<i for i,x in enumerate(xs))
def bits(xs,n):return [col(x>>i&1 for x in xs)for i in range(n)]
def product_mask(xs,u):
    return reduce(int.__and__,[xs[i] for i in u],unit)
def monos(xs,d):return [product_mask(xs,c) for k in range(d+1)for c in combinations(range(len(xs)),k)]
O=[x['o'] for x in states]
Os=bits(O,4)
unit=(1<<85)-1
G=[col(v==u for v in O)for u in sorted(set(O))]
def code(j):return [x['z'][j]for x in states]
def out(i,a,S):
    x=states[i];k=x['next'][a];y=states[k]
    return O[k]+16*S[k]+256*(k!=i)+512*x['done']+1024*x['sign']+2048*y['done']+4096*y['sign']
def matrices(S):
    return [bits([out(i,a,S) for i in range(85)],13)for a in range(5)]
def gap(S):
    X=Os+bits(S,4)
    rows=matrices(S)
    ans=[]
    for d in range(1,7):
        C=monos(X,d)
        B=monos(X,d-1)
        U=Span([v*sum(1<<(85*j)for j in range(5)) for v in C]+[v<<(85*j) for v in B for j in range(4)])
        t=len(U)
        for c in zip(*rows):U.add(sum(v<<(85*j)for j,v in enumerate(c)))
        ans.append([d,rank(C),t,len(U)-t])
        if t==425:break
    return ans
def symmetry():
    H=[x['c']+16*x['e']+32*x['s'] for x in states]
    bad={H[i]^H[j]for i,j in combinations(range(85),2)if O[i]==O[j]}
    free=set(range(1,64))-bad
    planes=sorted({tuple(sorted([a,b,a^b])) for a,b in combinations(free,2)if a^b in free})
    assert len(bad)==52 and planes==[(11,37,46),(14,37,43)]
    for j,m in enumerate(data['masks']):
        assert tuple(i for i in range(1,64) if not name(i,m))==planes[j]
    # Check both label generators on EVERY attained cut and every action.
    perm=[]
    for mask in [5,10]:
        swap=lambda x:x^(mask if dot(x,mask) else 0)
        perm.append([])
        for x in states:
            w=x['words'][0]
            t=''.join(abc[indices(swap(1<<abc.index(a)))[0]] for a in w)
            y=states[data['signed'][-1][data['words'].index(t)]]
            l,r=indices(mask)
            shift=sum((x['o']>>i&1)*(x['o']>>j&1)for i,j in combinations(range(l,r+1),2) if i==l or j==r)%2
            assert (swap(x['c']),x['e'],swap(x['o']),x['s']^shift)==(y['c'],y['e'],y['o'],y['s'])
            perm[-1].append(y['id'])
        for x in states:
            for j,k in enumerate(x['next']):
                assert perm[-1][k]==states[perm[-1][x['id']]]['next'][indices(swap(1<<j))[0]]
    print('Forbidden',len(bad),'safe',sorted(free),'kernels',planes)
    return dict(forbidden=sorted(bad),safe=sorted(free),kernels=planes,permutations=perm)
def obstruction(S):
    Z=bits(S,4)
    V=G+[x&g for x in Z for g in G]+[x&y&g for x,y in combinations(Z,2)for g in [unit]+Os]
    R=matrices(S)
    D=[r[j]^R[4][j]for r in R[:4]for j in [0,1,2,3,8,11,12]]
    Q=Span(V+D)
    assert len(Q)==rank(V)+4
    def stack(v):return sum(Q.reduce(z)[0]<<(85*j)for j,z in enumerate(v))
    tri=list(combinations(range(4),3))
    b=stack(product_mask(Z,t)for t in tri)
    P=[stack((product_mask(Z,set(t)-{p})&g)if p in t else 0 for t in tri) for g in G for p in range(4)]
    L=Span(P)
    residual=L.reduce(b)[0]
    assert residual
    bit=indices(residual)[0]
    dual=col((L.reduce(1<<i)[0]>>bit)&1 for i in range(340))
    assert dot(dual,b) and not any(dot(dual,v)for v in P)
    dims=[rank(V),len(Q),len(L),rank(P+[b])]
    print('V,V+D,shifts,augmented',dims,'degree profile',gap(S))
    return dict(dimensions=dims,grades=sorted(set(O)),columns=list(map(hex,P)),rhs=hex(b),dual=hex(dual),profile=gap(S))
def packing():
    sets={}
    for x in states:
        w=x['words'][0]
        suffix={v[len(w):]:s for v,s in data['terms'].items()if v.startswith(w)}
        key=tuple(suffix)
        signs=list(suffix.values())
        phi=[s^signs[0]for s in signs]
        if key not in sets:sets[key]=[phi,[0,0]]
        assert sets[key][0]==phi
        sets[key][1][signs[0]]+=len(x['words'])
    assert len(sets)==60
    assert all(k==j or not set(k)&set(j) for k,j in combinations(sets,2))
    M=sum(max(c)for _,c in sets.values());C=max(max(c)for _,c in sets.values())
    K=[max(C,(M+b)//(b+1),(231+2*b)//(2*b+1))for b in range(232)]
    print('Reset task only H M C and K to plateau',231,M,C,K[:K.index(C)+1])
    return dict(groups=[(k,*v)for k,v in sets.items()],M=M,C=C,K=K)
if __name__=='__main__':
    print('grade rank at degree 2',rank(monos(Os,2)))
    save('proof.json',dict(symmetry=symmetry(),packing=packing(),charts=[obstruction(code(j))for j in range(3)]))
