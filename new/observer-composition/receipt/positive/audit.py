"""Independent binary comparison checks. Standard library only."""
import sys,json
from itertools import combinations,product
from functools import reduce
from operator import xor,and_
from pathlib import Path

def parity(x):return x.bit_count()%2
def paired(x):return ((x&0x55555555)<<1)|((x&0xaaaaaaaa)>>1)
def standard(x,y):return parity(paired(x)&y)
def axes(d):return [1<<i for i in range(d)]
def old(d):
    # Recursive head-with-tail implementation of the positive certificate.
    if d<4:return []
    return ([(2,3),(6,7),(9,11),(11,12)] +
            [(16*a,16*b) for a,b in old(d-4)] +
            [(a,b+u) for a,b in [(2,3),(3,2),(6,7),(9,11)] for u in axes(d)[4:]])
def clique(d):
    if not d:return []
    return [1,2]+[3+(u<<2) for u in clique(d-2)]
def compact(d):
    a=clique(d)
    return [(a[i],a[j]) for i,j in combinations(range(d),2) if (i^1)!=j]
def dual(Q):
    return lambda u,v:parity(reduce(xor,(m for i,m in enumerate(Q) if u>>i&1),0)&v)
def table(Q):
    tab=[0]
    for v in Q:tab.extend([x^v for x in tab])
    return tab
def matrix(d,c):
    rows=[0]*d
    for k,(i,j) in enumerate(combinations(range(d),2)):
        if c>>k&1:rows[i]|=1<<j;rows[j]|=1<<i
    return rows
def xform(xs):return table(xs)
def symp(nonzero,d):
    # Offline proof audit. Charges no calls to the physical acquisition protocol.
    left=list(range(1,1<<d));pairs=[]
    while left:
        u=left[0]
        v=next(x for x in left if parity(nonzero[u]&x))
        left=[x for x in left if parity(nonzero[u]&x)==parity(nonzero[v]&x)==0]
        pairs.extend([u,v])
    assert len(pairs)==d and len(set(xform(pairs)))==1<<d
    return xform(pairs)
def matching(d,m):
    g=0
    for k,(i,j) in enumerate(combinations(range(d),2)):
        if m>>k&1:
            a=(1<<i)|(1<<j)
            if g&a:return False
            g|=a
    return True

def native(name,labels,B,tests,fail):
    p=lambda i:'p'+str(i)
    lines=['model '+name+' {',' port ['+','.join(map(p,labels))+']',
        ' compare = '+json.dumps([[B(u,v) for v in labels] for u in labels]),'}']
    for j,(u,v) in enumerate(tests):
        assert B(u,v)==int(j!=fail)
        lines += [f'case v{j} = [{p(v)}]',f'read a{j} = compare({p(u)},v{j})']
    lines+=['read zero = other(a0,a0)']
    for j in range(len(tests)):
        claim='refute' if j==fail else 'prove'
        lines.append(f'{claim} force(zero,0,a{j},1)')
        if j==fail:lines.append(f'prove force(zero,0,a{j},0)')
    body='\n'.join(lines)+'\n'
    file=Path(name+'.obl')
    if '--write' in sys.argv:file.write_text(body)
    assert body==file.read_text()

def fixedAxes(d,surv,bit):
    e=axes(d);rest=[x for x in range(1,1<<d) if x not in e]
    def ask(pair):
        a,b=pair
        return reduce(xor,(m for (x,y),m in bit.items() if bool(a&x and b&y)!=bool(a&y and b&x)),0)
    on={}
    for i,j in combinations(range(1,1<<d),2):
        if standard(i,j):on[(i,j)]=on[(j,i)]=ask((i,j))
    def mask(names):
        return reduce(and_, (on[p] for p in combinations(names,2) if p in on),surv)
    base=mask(e)
    edge={i:mask(e+[i]) for i in rest}
    goal=d*(d-2)//2
    rows=[]
    for r in range(d-1):
        count=0
        minimum=surv.bit_count()
        eg=None
        short=None
        for ss in combinations(rest,r):
            a=base
            for u in ss:a&=edge[u]
            for p in combinations(ss,2):a&=on.get(p,surv)
            minimum=min(minimum,a.bit_count())
            if a.bit_count()==1:
                count+=1
                if eg is None:eg=ss
                if short is None:
                    qs=[p for p in combinations(e+list(ss),2) if p in on]
                    for selected in combinations(qs,goal):
                        if reduce(and_,(on[p] for p in selected),surv).bit_count()==1:
                            short=[ss,selected]
                            break
        rows.append(dict(extras=r,count=count,minSurvivors=minimum,witness=eg,short=short))
        if short:return rows
    raise AssertionError('missing clique')

def small(d):
    N=d*(d-1)//2
    m=1<<N
    q=[old(d),compact(d)]
    coef={4:[(1,6),(2,5),(8,5),(8,6)],
          6:[(1,2),(1,19),(1,63),(2,5),(2,19),(2,63),(4,8),(8,5),(8,63),(32,19),(32,63),(5,19)]}
    q.append(coef[d])
    nd=0
    survivors=[[0]*(len(p)+1) for p in q]
    rival=[[None]*len(p) for p in q]
    positive=[0]*m
    for c in range(m):
        Q=matrix(d,c)
        z=table(Q)
        if len(set(z))!=1<<d:continue
        nd|=1<<c
        positive[c]=1
        f=symp(z,d)
        for s,qs in enumerate(q):
            misses=[j for j,(u,v) in enumerate(qs) if not parity(z[u]&v)]
            assert all(parity(z[f[u]]&f[v]) for u,v in qs)
            if not misses:
                assert all(v==paired(x) for x,v in enumerate(z))
                survivors[s][-1]+=1
            if len(misses)==1:
                j=misses[0]
                survivors[s][j]+=1
                if rival[s][j] is None:rival[s][j]=c
    assert nd.bit_count()=={4:28,6:13888}[d]
    for i in range(N):
        for j in range(m):
            if not j>>i&1:positive[j]+=positive[j^(1<<i)]
    # All-positive claims on any d named axes.
    counts={}
    for s,h in enumerate(positive):
        assert (h==1)==matching(d,m-1-s)
        if h==1:counts[s.bit_count()]=counts.get(s.bit_count(),0)+1
    info={}
    for i,(qs,r) in enumerate(zip(q,survivors,strict=True)):
        assert r[-1]==1 and all(r)
        labels=sorted(set(sum((list(p) for p in qs),[])))
        assert len(set(table(labels)))==1<<d
        if i==2:labels=sorted(set(labels+axes(d)))
        tag=['Block','Clique','Repair'][i]+str(d)
        j=len(qs)-1
        fail=dual(matrix(d,rival[i][j]))
        native(tag,labels,standard,qs,None)
        native(tag+'Miss',labels,fail,qs,j)
        info[tag]=dict(labels=labels,positive=qs,alternativesAfterDeletion=r[:-1],refusalCoefficient=rival[i][j])
    bit={p:sum(1<<u for u in range(m) if u>>k&1) for k,p in enumerate(combinations(axes(d),2))}
    extension=fixedAxes(d,nd,bit)
    assert extension[-1]['extras']==d//2 and extension[-1]['short'][-1]==tuple(coef[d])
    assert [item['minSurvivors'] for item in extension]=={4:[10,2,1],6:[1936,64,4,1]}[d]
    return dict(d=d,laws=nd.bit_count(),basisCounts=counts,tests=info,fixedAxesExtension=extension)

if __name__=='__main__':
    seq=[small(d) for d in [4,6]]
    for v in seq:
        print(v['laws'],'laws, basis certificate counts',v['basisCounts'],v['fixedAxesExtension'])
    p=Path('fixtures.json')
    text=json.dumps(seq,indent=2)+'\n'
    if '--write' in sys.argv:p.write_text(text)
    assert text==p.read_text()
