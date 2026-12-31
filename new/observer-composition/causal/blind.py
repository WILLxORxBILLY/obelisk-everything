"""Learn the actual law from only a five-record positive starting packet."""
from survey import *
from random import Random
def construct(V,R,need,seed=0):
    rng=Random(seed); tree=[];data=Counter()
    tests=list(R)
    def finish(U,C,h,k,history):
        # U singleton, C rivals passing previous delivered hits.
        required=max(0,need-k)
        options=[p for p in tests if U&p and p not in history]
        for t in range(16000):
            l=rng.sample(options,need-required)
            z=V
            for p in rng.sample(history,required)+l:z&=p
            if z==U:
                out=-1
                for w in reversed(l):
                    tree.append([*R[w],-2,out]);out=len(tree)-1
                return out
        return None
    def go(U,C,k,miss,history):
        if U.bit_count()==1:return finish(U,C,U.bit_length()-1,k,history)
        if miss>=need or k<=0:return None

        data[k,miss]+=1
        if sum(data.values())>4000:raise ValueError(data)
        n=U.bit_count()
        target=.5 if miss<=3 else [.48,.4,.3][miss-4]
        cand=[]
        for p in tests:
            m=(U&p).bit_count()
            if m and m<n:cand.append((abs((n-m)/n-target)+rng.random()*.004,p))
        for _,p in sorted(cand)[:80]:
            end=len(tree)
            a=go(U&~p,C,k-1,miss+1,history)
            if a is None:continue
            b=go(U&p,C&p,k-1,miss,history+[p])
            if b is not None:
                tree.append([*R[p],a,b]);return len(tree)-1
            del tree[end:]
        return None
    result=go(V,V,need*2,0,[])
    assert result==len(tree)-1
    return tree
def run(n):
    S=ref if n==6 else [(5,8)]
    base=nd(n)
    for u,v in S:base&=bitset(n,wedge(n,u,v))
    R={}
    for u,v in combinations(range(1,1<<n),2):
        t=bitset(n,wedge(n,u,v))&base
        if t and t!=base:R.setdefault(t,(u,v))
    def packed(y):return sum(1<<j for j,h in enumerate(indices(base)) if y>>h&1)
    T={packed(g):pair for g,pair in R.items()}
    k=7 if n==6 else 3
    V=(1<<base.bit_count())-1
    for seed in range(10):
        try:
            tr=construct(V,T,k,seed);break
        except (AssertionError,ValueError):pass
    assert tr
    E={};rng=Random(35);trials=0
    for i,h in enumerate(indices(base)):
        opts=[p for p in T if p>>i&1]
        for j in range(200000):
            Z=V
            candidate=rng.sample(opts,k)
            for t in candidate:Z&=t
            if Z==1<<i:break
        else:raise AssertionError(h)
        E[h]=[T[p] for p in candidate]
        trials=max(trials,j+1)
    print(n,len(E),'worlds',len(T),'distinct tests',len(tr),'records',seed,'seed',trials,'max trials')
    return dict(seed=seed,base=S,tree=tr,proofs=E)
if __name__=='__main__':
    Path('trees.json').write_text(json.dumps({n:run(n) for n in (4,6)},separators=(',',':'))+'\n')
