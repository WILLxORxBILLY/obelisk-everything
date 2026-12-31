"""Moment, roster and terminal-state controls. Only standard-library integers."""
from itertools import product,combinations
from collections import Counter

def axes(r):return [1<<i for i in range(r)]
def parity(v):return v.bit_count()&1
def xor(seq):
    v=0
    for x in seq:v^=x
    return v
def families(k,add=False):
    # Full rank symplectic bank, first half pairwise silent.
    n=k+2+2*add
    W=axes(2*n)
    block=[x for x in range(1<<(k+2)) if parity(x)]
    if add:return W,W+[3+(x<<2) for x in block]
    return W,W[k+2:]+[x for x in block if x.bit_count()>1]
def signature(w,k):
    return tuple(xor((x&b)==b for x in w)
         for d in range(1,k+1) for t in combinations(axes(max(w).bit_length()),d) for b in [sum(t)])
def closure(w):
    n=max(w).bit_length()//2
    # First mate hits all first axes. Mate j>0 hits first axis j only.
    def B(x,y):
        def half(x,y):
            return (((x>>n)&1)*parity(y% (1<<n)))^parity(((x>>n)&~1)&y)
        return half(x,y)^half(y,x)
    assert all(any(B(x,y) for y in axes(2*n)) for x in range(1,1<<(2*n))) if n<=5 else True
    # Directed generation certificates using the same hub in both directions.
    hub=1<<n
    def build(src,need):
        first=[x for x in src if x<hub]
        pred={0:[]}
        for v in first:
            for s,lst in list(pred.items()):pred.setdefault(v^s,lst+[v])
        for t in set(need)-set(src):
            h=hub
            for v in pred[t]:
                assert B(h,v)
                h^=v
            assert B(h,hub) and h^hub==t
    return build
def rank(xs):
    p={}
    for u in xs:
        while u:
            i=u.bit_length()
            if i not in p:p[i]=u;break
            u^=p[i]
    return len(p)
def paired(r,word):
    w=axes(r)
    for p,(i,j) in enumerate(combinations(range(r//2),2)):
        if word>>p&1:
            for a,b in ((i,j),(j,i)):
                for k in (0,1):w[2*a+k]^=3<<(2*b)
    return w
def mul(w,x,y):
    return xor(u for u in w if parity(u&x)*parity(u&y))
def monitor(n,h,events):
    state=0
    for x in events:
        if x>=0:state^=1<<x
    return state,len(events)%(h+1)
def main():
    for k in range(3,6):
        for add in (False,True):
            a,b=families(k,add);D=set(a)^set(b)
            assert len(set(b))==len(b) and all(map(parity,b))
            assert len(b)-len(a)==2**(k+1)-(0 if add else 2*(k+2))
            assert signature(a,k)==signature(b,k)
            if k<5:assert signature(a,k+1)!=signature(b,k+1)
            else:
                mask=63<<(2*add)
                assert xor((v&mask)==mask for v in D)==1
            build=closure(a);build(a,b);build(b,a)
            print('order',k,'addition' if add else 'replacement','widths',len(a),len(b),'difference',len(D),'rank',rank(D))
    # Exact binary moment kernels on all odd points. Enumerate by elimination.
    for r in range(4,7):
        W=[x for x in range(1<<r) if parity(x)]
        piv={};null=[0]
        for i,w in enumerate(W):
            a=sum(v<<j for j,v in enumerate(signature([w,1<<r],3)))
            # Remove the padding point, used solely for a common coordinate length.
            a^=1<<r
            c=1<<i
            while a:
                j=a.bit_length()
                if j not in piv:piv[j]=a,c;break
                v,b=piv[j];a^=v;c^=b
            if not a:null+=[x^c for x in null]
        E=sum(1<<W.index(e) for e in axes(r))
        hist=Counter()
        for d in null:
            a=[v for i,v in enumerate(W) if d>>i&1]
            if d:
                assert not any(signature(a,3))
                assert len(a)-2*rank(a)>=6 and (E^d).bit_count()>=r+6
            hist[(E^d).bit_count()-r]+=1
        print('odd frame fibre',r,sorted(hist.items()))
    # Full alphabet of visits, including wrong and absent-root commits.
    for n,h in [(1,3),(2,3),(3,3),(4,2),(5,2)]:
        L=n+h; states=set();words=0
        for t in range(L+1):
            for u in product(range(-1,n),repeat=t):
                words+=1
                assert (monitor(n,h,u)==((1<<n)-1,n%(h+1)))==(sorted(u)==list(range(n)))
        for s,i in product(range(1<<n),range(h+1)):
            u=[j for j in range(n) if s>>j&1]+[-1]*(n+i-s.bit_count())
            states.add(monitor(n,h,u))
        assert len(states)==(h+1)*(1<<n)
        print('terminal',n,h,'words',words,'separated prefixes',len(states))
    for r in (4,6,8):
        seen=set()
        for word in range(1<<(r//2*(r//2-1)//2)):
            a=paired(r,word)
            assert all(parity(x&y)==(i==j) for i,x in enumerate(a) for j,y in enumerate(a))
            seen.add(tuple(sorted(a)))
        assert len(seen)==word+1
        print('paired learned geometries',r,len(seen))
if __name__=='__main__':main()
