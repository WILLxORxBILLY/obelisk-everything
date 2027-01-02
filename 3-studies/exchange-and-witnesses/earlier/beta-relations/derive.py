"""Derive the cost boundary from lines.json alone. Binary integer rows, low bit first."""
import json
from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path

def bits(v):
    while v:
        b=v&-v
        yield b.bit_length()-1
        v-=b
def ids(v):return [i+1 for i in bits(v)]
def count(x):return bin(x).count('1')
def parity(x):return count(x)&1
def fold(items):
    s=0
    for x in items:s^=x
    return s
def reduce_rows(rows):
    piv={};dep=[]
    for n,x in enumerate(rows):
        s=1<<n
        while x:
            i=x.bit_length()-1
            if i not in piv:
                piv[i]=(x,s);break
            y,m=piv[i];x^=y;s^=m
        if not x:dep.append(s)
    return piv,dep
def rank(rows):return len(reduce_rows(rows)[0])
def kernel(rows,n):
    piv,_=reduce_rows(rows)
    for i in range(n):
        if i in piv:continue
        x=1<<i
        for j,(a,_) in sorted(piv.items()):
            if parity(x&a):x|=1<<j
        yield x
def span(base):
    base=list(base)
    for i in range(1<<len(base)):yield fold(base[j] for j in bits(i))
def solve(rows,b):
    piv,_=reduce_rows([a*2+c for a,c in zip(rows,b)])
    assert 0 not in piv
    x=1
    for j,(a,_) in sorted(piv.items()):
        if parity(a&x):x|=1<<j
    return x>>1
def B(a,b):
    return parity(fold(1<<(j^1) for j in bits(a))&b)
def phase(x,y):
    t=0
    while x and y:
        a,b=x%4,y%4
        if a*b and a!=b:t+=1 if (a,b) in ((1,3),(3,2),(2,1)) else -1
        x>>=2;y>>=2
    return t%4
def incidence(M):
    labels=sorted(set(x for l in M for x in l))
    rows=[sum(1<<labels.index(x) for x in l) for l in M]
    deps=reduce_rows(rows)[1]
    return labels,rows,deps
def wedge(a,b):
    return sum((((a if b>>j&1 else 0)^(b if a>>j&1 else 0))&((1<<j)-1))<<(j*(j-1)//2) for j in range(1,max(a,b).bit_length()))
@lru_cache(None)
def positions(w):return [(i,j) for j in range(w) for i in range(j)]
def matrix(form,w):
    K=[0]*w
    for i in bits(form):
        a,b=positions(w)[i]
        K[a]|=1<<b;K[b]|=1<<a
    return K
def constraints(M,v,deps):
    rows=[wedge(v[a],v[b]) for a,b,c in M]
    assert all(v[a]^v[b]==v[c] for a,b,c in M)
    for d in deps:
        word=[x for j in bits(d) for x in M[j]]
        rows.append(fold(wedge(v[x],v[y]) for j,x in enumerate(word) for y in word[j+1:] if x>y))
    return rows
def direct(M,r):
    _,_,deps=incidence(M)
    if not deps:return True # The native B always works on compatible pairs without cycles.
    eq=constraints(M,range(1<<r),deps)
    return any(rank(matrix(k,r))==r for k in span(kernel(eq,r*(r-1)//2)))
def coordinates(K):
    w=len(K)
    def pair(x,y):return parity(fold(K[b] for b in bits(x))&y)
    Q=[1<<i for i in range(w)]
    planes=[]
    while True:
        ab=next(((a,b) for a,b in combinations(Q,2) if pair(a,b)),None)
        if ab is None:break
        a,b=ab;planes.append(ab)
        Q=[x^(a*pair(x,b))^(b*pair(x,a)) for x in Q if x not in ab]
    def send(x):
        return sum((pair(x,b)+2*pair(x,a))<<(2*j) for j,(a,b) in enumerate(planes))
    return send
def zero(M,r,limit=None):
    # Enumerate graphs with at most two extra binary coordinates.
    labels,rows,deps=incidence(M)
    native=[sum(((x>>j)&1)<<i for i,x in enumerate(labels)) for j in range(r)]
    assert rank(native)==r
    extra=[]
    for v in kernel(rows,len(labels)):
        if rank(native+extra+[v])>r+len(extra):extra.append(v)
    U=sorted(span(extra))
    def spaces():
        yield ()
        for a in U[1:]:yield (a,)
        for a,b in combinations(U[1:],2):
            if b<(a^b):yield a,b
    trials=0
    for t,extra_rows in enumerate(spaces(),1):
        w=r+len(extra_rows)
        vals={x:x+sum(((row>>i)&1)<<(r+j) for j,row in enumerate(extra_rows)) for i,x in enumerate(labels)}
        eq=constraints(M,vals,deps)
        for k in span(kernel(eq,w*(w-1)//2)):
            trials+=1
            if limit is not None and trials>limit:raise ValueError("Zero search limit")
            K=matrix(k,w)
            if rank(K)!=r:continue
            fp={fold(K[b] for b in bits(x)) for x in vals.values()}
            if 0 in fp or len(fp)!=len(labels):continue
            image=coordinates(K)
            f=[None]*(1<<r);f[0]=0
            for x in labels:f[x]=image(vals[x])
            piv,_=reduce_rows(x+(f[x]<<r) for x in labels)
            graph=set(span(a for a,_ in piv.values()))
            rest=set(range(1<<r))-set(f)
            for x in range(1<<r):
                if f[x] is None:
                    f[x]=min(y for y in rest if x+(y<<r) in graph)
                    rest.remove(f[x])
            signs=solve(rows,[phase(f[a],f[b])//2 for a,b,c in M])
            neg=[labels[j] for j in bits(signs)]
            assert sorted(f)==list(range(1<<r))
            for a,b,c in M:
                assert f[a]^f[b]==f[c]
                assert (phase(f[a],f[b])+2*len({a,b,c}&set(neg)))%4==0
            return dict(labels=len(labels),dimension=w,spaces=t,trials=trials,extra=extra_rows,form=k,perm=f,negative=neg)
    raise ValueError('No separating form found within this search limit. This does not exclude other zero realizations.')
def subset(a,b):return (a&b)==a
def run():
    assert __debug__
    M=json.loads(Path('lines.json').read_text());r=6
    assert all(0<a<b<c<64 and a^b==c and not B(a,b) for a,b,c in M)
    assert len(M)==len(set(map(tuple,M)))==26
    z=zero(M,r)
    print('Zero construction:',{k:v for k,v in z.items() if k not in ['perm','negative']})
    labels,rows,deps=incidence(M)
    assert len(deps)==1
    core=deps[0];allm=(1<<len(M))-1;other=allm^core
    print('Unique dependency',ids(core))
    eq=constraints(M,range(64),deps)
    required=[eq[j] for j in bits(core)]+[eq[-1]]
    K=list(span(kernel(required,15)))
    forms=[k for k in K if rank(matrix(k,6))==6]
    allowed={sum((not parity(k&x))<<i for i,x in enumerate(eq[:-1])) for k in forms}
    assert all(subset(core,a) for a in allowed)
    maximal=sorted(a for a in allowed if not any(a!=b and subset(a,b) for b in allowed))
    print('Core rank',rank(required),'candidates',len(K),'nonsingular',len(forms),'maximal',len(maximal))
    assert (len(K),len(forms),len(maximal))==(128,16,12)
    # Each bit represents one maximal floor menu. A selected line rules out absent bits.
    drop=[allm^(1<<j) for j in bits(core)]
    facets=drop+maximal
    masks=[sum(((a>>i)&1)<<j for j,a in enumerate(facets)) for i in range(len(M))]
    ALL=(1<<len(facets))-1
    transitions=sorted(set(masks[i]>>8 for i in bits(other)))
    classes={4095}
    for a in transitions:classes.update([c&a for c in classes])
    assert len(classes)==101
    classes=sorted(classes)
    groups=[[j+1 for j in bits(other) if masks[j]>>8==a] for a in transitions]
    print('Outside classes',groups)
    assert groups[transitions.index(4095)]==[12,14]
    print('Minimal continuation states',256*len(classes))
    cap=1<<count(other)
    outs=list(bits(other))
    profiles=[4095]*cap
    for u in range(1,cap):
        i=(u&-u).bit_length()-1
        profiles[u]=profiles[u^(1<<i)]&(masks[outs[i]]>>8)
    assert set(profiles)==set(classes)
    minima=[];hist=Counter()
    for u in range(cap):
        if not profiles[u]:
            hist[count(u)+8]+=1
            if all(profiles[u^(1<<j)] for j in bits(u)):
                minima.append(core|sum(1<<outs[j] for j in bits(u)))
    imp=[sum(1 for u,v in enumerate(profiles) if v and not profiles[u|(1<<j)]) for j in range(18)]
    impacts=[imp[outs.index(i)] if i in outs else profiles.count(0) for i in range(26)]
    print('Costs',{8:(1<<26)-profiles.count(0),16:profiles.count(0)})
    print('Minimal expensive menus',len(minima),sorted(Counter(map(count,minima)).items()))
    assert len(minima)==85 and profiles.count(0)==219012
    print('One-line pivotal counts',impacts)
    print('Dimension 16 by number of lines',sorted(hist.items()))
    # Scope probes. Complete a grid with each allegedly irrelevant line.
    probes=[([12,23],[[5,16,21],[12,16,28],[5,49,52],[21,40,61]]),
            ([14,19,16,13],[[15,32,47],[19,45,62]])]
    for ix,extra in probes:
        grid=[M[j-1] for j in ix]+extra
        assert all(a^b==c and not B(a,b) for a,b,c in grid)
        assert not direct(grid,6) and all(direct(grid[:j]+grid[j+1:],6) for j in range(6))
        assert rank(sum(grid,[]))==4
        print('Outside test',ix[0],'forced to 16 by',grid)
    data=dict(lines=M,zero=z,core=core,forms=forms,facets=facets,masks=masks,classes=classes,
              groups=groups,minima=minima,impacts=impacts,hist=dict(hist),probes=probes)
    expected=json.dumps(data,separators=(',',':'))+'\n'
    path=Path('boundary.json')
    if path.exists():assert path.read_text()==expected
    else:path.write_text(expected)
if __name__=='__main__':run()
