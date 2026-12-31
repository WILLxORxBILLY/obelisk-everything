from audit import *
from learned.panel import rows,act
def grow(M):
    L={frozenset([0])}
    while L:
        yield L
        L={u|v for u in L for x in M-u if (v:=frozenset(x^y for y in u))<=M}
def words(v):
    return span(x for x in rows if all(not dot(y,x) for y in v))
a,b=change(6)
assert len(a)==32 and len(b)==320 and not a.keys()&b.keys()
S=a|b
D=S.keys()-{0}
trans={x:sum(1<<i for i,y in enumerate(rows) if dot(x,y)) for x in D}
neg=[sum(1<<x for x in D if not dot(x,y))for y in rows]
# No four rows isolate the identity. All three-element prefixes, any last row.
for u,v,w in combinations(neg,3):
    k=u&v&w;t=(1<<155)-1
    while k and t:
        q=k&-k;k^=q;t&=trans[q.bit_length()-1]
    assert t==0
proposal=[507,759,893,990,998]
assert all(act(proposal,x) for x in D)
missed=set(range(1024))-{x^y for x in a for y in S}
sizes=[len(l) for l in grow(missed)]
assert sizes==[1,42,200,120,16]
fixed=[7,56,448,217,75,512]
assert all(act(fixed,x)!=act(fixed,y) for x in a for y in S if x!=y)
for y in proposal+fixed:
    assert y in rows
    for x in axes(10):
        p,q,r=rows[y]
        assert dot(y,x)==(dot(table(6,x)(p,q),r)^dot(p&q,r))
def answer(w,e,mode):
    try:mode(w,e);return True
    except Refuse:return False
def signature(e,n):
    f=[]
    for j in range(max(e).bit_length()):
        v=sum(1<<i for i,s in enumerate(e) if s>>j&1)
        f.append(v)
    return tuple(f)
def adequate(e):
    c=Counter(e)
    if max(c.values())<=2:return True
    if max(c.values())!=3:return False
    k=next(i for i in c if c[i]==3)
    u=list(e);u.remove(k);u.remove(k)
    return len(span([2*i+1 for i in u]))==len(u)
def signature_test(n,cls):
    # quotient by translations of signatures and permutations of coordinates
    out=[]
    diffs=[]
    for d in cls:
        if not d:continue
        op=table(n,d)
        diffs.append({x for x in range(1<<n) if all(op(x,y)==x&y for y in axes(n))})
    from itertools import combinations_with_replacement
    for k in range(1,4):
        groups=Counter()
        for t in combinations_with_replacement(range(1<<k),n-1):
            sig=(0,)+t
            ok=not any(h.issuperset(signature(sig,n)) for h in diffs)
            assert ok==adequate(sig),(n,sig,ok)
            groups[ok]+=1
        out.append([groups[False],groups[True]])
    return out
answerlog={}
def check(n):
    ac,fail=change(n)
    stats=Counter()
    for d in range(1<<comb(n-1,3)):
        m=table(n,d)
        intended=sorted(ac[d]) if d in ac else None
        w=read(m,n)
        out=compile_frame(w,seed=d+203,mode=exact,proposal=axes(n))
        assert out==intended
        stats['full']+=1
        if d in ac or d in fail:
            for mode in [masks,cuts]:
                assert answer(read(m,n),axes(n),mode)==(d==0)
                for seed in (11,d+1):
                    w=read(m,n)
                    out=compile_frame(w,seed,mode)
                    assert out==intended
                    stats[mode.__name__]+=1
        if n==6 and d in (0,75,656,800,3,1022):
            w=read(m,n)
            out=compile_frame(w,seed=45,mode=exact)
            answerlog[d]=dict(out=out,log=w.log)
        for s in range(2):
            rng=Random(d*2+s)
            while True:
                x,y=rng.randrange(1<<n),rng.randrange(1<<n)
                if len(span([x,y,(1<<n)-1]))==3:break
            w=read(m,n)
            assert trial(w,x,y)==(m(x,y)!=m(x,m(x,y))) and len(w.log)<=2*n-7
            stats['trial']+=1
    return dict(n=n,tests=stats,signatures=signature_test(n,ac|fail))
def sampler():
    data={}
    for n in range(2,13):
        v=intersect(n)
        # For each nonzero linear form the rows it hits must span.
        assert all(len(span(t for t in v if dot(t,a)))==n for a in range(1,1<<n))
        data[n]=len(v)
    return data
def higher():
    rng=Random(52)
    for n in [7,8,10,12,17,24,32,64]:
        for _ in range(5):
            e=axes(n)
            for _ in range(n*2):
                v=rng.randrange(1<<n);v^=dot(v,v)
                e=[z^v*dot(z,v)for z in e]
            m=frame(e)
            assert compile_frame(read(m,n),n)==sorted(e)
            assert answer(read(m,n),e,cuts)
            assert answer(read(m,n),e,masks)
            a,b=e[:3],e[3:6]
            f=b+[add(b),add(a)]+[x^add(a+b) for x in a]+e[6:]
            for mode in (cuts,masks):
                assert not answer(read(frame(f),n),e,mode)
def blind():
    # Find a pure defect escaping the two-spare panel outside the promise.
    for d in range(1,1024):
        if answer(read(table(6,d),6),axes(6),masks):
            assert d not in S
            return d
    raise AssertionError
def scalar_panel(z):return [[x,*rows[x]]for x in z]
if __name__=='__main__':
    higher()
    data=dict(hits=sampler(),fixed=scalar_panel(fixed),proposal=scalar_panel(proposal),
              blind=blind(),sizes=sizes,classes=[check(n) for n in (5,6)],runs=answerlog,
              labels={x:act(fixed,x) for x in S},frames=a)
    from pathlib import Path
    Path('checks.json').write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
    print(data['classes'],data['blind'],data['hits'])
