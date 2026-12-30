"""Report 10. Exact adversarial decoder tests. Counts simulate legal answers only."""
from itertools import product
from pathlib import Path
import json
import sys
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'replace'))
from examples import Bank

def norm(a,b):
    assert len(a)==len(b)
    return max(abs(x-y) for x,y in zip(a,b))

def winner(v):
    return v.index(max(v))

def prune(lists,m,k,t):
    def support(v):
        return sum(any(norm(v,w)<=2*k for w in L) for L in lists)
    ns=[[support(v) for v in L] for L in lists]
    out=[]
    for L,H in zip(lists,ns):
        for v,h in zip(L,H):
            if h>=len(lists)-t and all(norm(v,w)>4*k for w in out):
                out.append(v)
    assert len(out)<=m
    return ns,out

def circuit(n,limits):
    B=Bank(n)
    a=B.gate
    def low(bound):
        t=n
        for i in reversed(range(2,n)):
            x=a(i)
            t=(B.either if bound>>(n-1-i)&1 else a)(x,t)
        return t
    def mux(bit,l,r):
        return B.either(a(a(bit),l),a(bit,r))
    p,q,r,s=map(low,limits)
    return B,mux(0,mux(1,p,q),mux(1,r,s))

def guard():
    m,n=2,11
    k=2*m*(m+1)+1
    d=32*n
    g=d*k
    limits=[96,99,396,433]
    B,e=circuit(n,limits)
    def accept(w):return int(w[2:],2)<limits[int(w[:2],2)]
    table={}
    for w in map(''.join,product('01',repeat=n)):
        v=list(map(int,w))+[0,1]
        for o in B.ops:v.append(1-v[o[0]] if len(o)==1 else v[o[0]]&v[o[1]])
        table[w]=v[e]
        assert v[e]==accept(w)
    assert sum(table.values())==1<<(n-1)
    kept=['']
    rounds=[]
    for i in range(1,n+1):
        children=sorted({w+c for w in kept for c in '01'})
        den=1<<(n-i)
        nums=[sum(x for a,x in table.items() if a.startswith(w)) for w in children]
        truth=[g*x for x in nums]
        bad=[]
        lists=[]
        for h in range(k):
            tests=range(h,g+1,k)
            if any(3*abs(t-j*den)<den for t in truth for j in tests):
                bad.append(h)
                lists.append([]) # off promise. Try to deprive the decoder of every useful reply.
            else:
                v=[max((j for j in tests if j*den<=t),default=0) for t in truth]
                assert norm([den*x for x in v],truth)<=den*k
                fake=[0]*len(v)
                fake[nums.index(min(nums))]=tests[-1]
                lists.append([fake,v]) # legal but wrong first suggestion
        assert len(bad)<=2*m
        ns,reps=prune(lists,m,k,2*m)
        assert any(norm([den*x for x in v],truth)<=5*den*k for v in reps)
        kept=sorted({children[winner(v)] for v in reps})
        assert 1<=len(kept)<=m
        assert max(nums[children.index(w)] for w in kept)*d>=(d//2-10*i)*den
        rounds.append(dict(children=children,numerators=nums,denominator=den,bad=bad,
                           lists=lists,support=ns,reps=reps,kept=kept))
    assert rounds[1]['numerators']==limits and rounds[1]['bad']==[0,1,3,9]
    assert [table[w] for w in kept]==[0,1]
    src=B.encode(e,[(tuple(map(int,w)),table[w]) for w in kept])
    print('Exact circuit',*(src[x] for x in ('H','L','c','V','A','T')))
    print('All 2048 seeds, 1024 pass. Rounds',n,'phases',k,'bad counts',[len(x['bad']) for x in rounds])
    print('Second level',rounds[1]['numerators'],'bad phases',rounds[1]['bad'])
    print('Final candidates',kept,'verified',[table[w] for w in kept])
    return dict(m=m,n=n,K=k,D=d,G=g,source=src,rounds=rounds)

def poison(v):
    # Keep the actual legal lists at depth two. Replace each illegal list
    # independently by any subset of up to two maximal-coordinate decoys.
    r=v['rounds'][1]
    g,k,m=v['G'],v['K'],v['m']
    options=[[]]+[[[int(i==j)*g for i in range(4)] for j in range(4) if mask>>j&1]
                  for mask in range(1,16) if mask.bit_count()<=2]
    lists=r['lists'].copy()
    # Support caching depends only on legal lists and these 4 decoy vectors.
    vectors={tuple(w) for l in lists+options for w in l}
    masks={w:[any(norm(w,x)<=2*k for x in l) for l in lists+options] for w in vectors}
    tested=0
    for changes in product(range(len(options)),repeat=4):
        for h,c in zip(r['bad'],changes):lists[h]=options[c]
        reps=[]
        for L in lists:
            for w in L:
                mask=masks[tuple(w)]
                score=sum(mask[:k])+sum(mask[k+c] for c in changes)
                if score>=k-2*m and all(norm(w,x)>4*k for x in reps):reps.append(w)
        assert len(reps)<=m and 3 in map(winner,reps)
        if tested%997==0:assert reps==prune(lists,m,k,2*m)[1]
        tested+=1
    print('Depth 2 independent illegal list attacks',tested,'all retain true maximum')
    return tested

def packing():
    rows=[]
    for m in range(1,9):
        t=2*m
        k=(m+1)*t
        tested=0
        vectors=[[int(i==j)*k for i in range(m+1)] for j in range(m+1)]
        lists=[[v for v in vectors if v!=s] for s in vectors for _ in range(t)]
        for i,v in enumerate(vectors):
            legal=[v in L for L in lists]
            assert sum(legal)==k-t
            assert all(winner(u)!=i for j,L in enumerate(lists) if not legal[j] for u in L)
            tested+=1
        assert k*(m+1)-k*m==(m+1)*t and (k+1)*(m+1)-(k+1)*m>(m+1)*t
        rows.append(dict(m=m,t=t,K=k,worlds=tested,support=k-t))
    print('Abstract packing equality controls',len(rows),'sizes,',sum(r['worlds'] for r in rows),'potential maxima')
    return rows

if __name__=='__main__':
    v=guard()
    v['poison']=poison(v)
    v['packing']=packing()
    p=here/'phases.json'
    data=json.dumps(v,separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(data)
    assert p.read_text()==data
    print('PASS')
