"""Enumerate the two actor protocols by subspace inversion. Labels are actual nonzero vectors."""
import json,sys,itertools,math
from pathlib import Path
from collections import Counter
from functools import lru_cache
from operator import xor
from functools import reduce
def save(name,data):
    path=Path('certificates/'+name+'.json')
    text=json.dumps(data,indent=1,sort_keys=True)+'\n'
    if '--write' in sys.argv:path.write_text(text)
    assert path.read_text()==text,name
def link(x,y):
    return ((((x&85)<<1)|((x&170)>>1))&y).bit_count()%2
def elimbasis(rows):
    b={}
    for j,x in enumerate(rows):
        y=1<<j
        while x:
            i=x.bit_length()
            if i not in b:b[i]=x,y;break
            h,m=b[i];x^=h;y^=m
    return b
def script(b,x):
    y=0
    while x:
        h,m=b[x.bit_length()];x^=h;y^=m
    return [i for i in range(y.bit_length()) if y>>i&1]
def trial(m):
    if m==4:return [3,10,14,15],[1,7,4,11,9],[[0,3,7,12],[1,2,10],[4,6,8],[5,9],[11,13]]
    if m==6:return [14,35,62,63],[52,1,7,4,3],[[0,3,5,8],[1,2,11,14],[4,7,9],[6,10,12],[13,15]]
    raise ValueError
def protocol(m):
    A,J,used=trial(m)
    H=sorted(set(range(1,2**m))-set(A+J))
    pairs=[None]*(10+m)
    assert not set(A)&set(J) and all(link(1,a) for a in A)
    assert len(elimbasis(A))==len(A)
    for j,ids in zip(J,used):
        starts=[a for a in A if link(1^a,j)]
        assert len(starts)==len(ids)
        for a,i in zip(starts,ids):
            assert pairs[i] is None
            pairs[i]=(a,j)
    for a in A:
        js=[j for x,j in pairs if x==a]
        assert len(js)==len(elimbasis(js))
    return A,J,H,pairs
def subspaces(m):
    for d in range(m+1):
        c=m-d;mu=(-1)**c*2**(c*(c-1)//2)
        for piv in itertools.combinations(range(m),d):
            pos=[(i,j) for i,p in enumerate(piv) for j in range(p+1,m) if j not in piv]
            for bits in range(1<<len(pos)):
                rows=[1<<p for p in piv]
                for k,(i,j) in enumerate(pos):rows[i]|=((bits>>k)&1)<<j
                pts=[0]
                for r in rows:pts+=[x^r for x in pts]
                yield mu,set(pts)
def walk(m,t,C,pairs):
    # Backward from end 4. Count all suffixes whose actors lie in each flat.
    counts=[0]*len(pairs)
    for mu,U in subspaces(m):
        if 5 not in U:continue
        ix=[i for i,p in enumerate(pairs) if U.issuperset(p)]
        if not ix:continue
        actors=U.intersection(C);f={4:1}
        adj={z^1:[z^1^a for a in actors if link(z^1,a)] for z in U}
        for _ in range(t):f={x:sum(f.get(y,0) for y in adj[x]) for x in adj}
        for i in ix:counts[i]+=mu*f[reduce(xor,pairs[i],1)]
    return counts
def witnesses(m,t,H,pairs):
    @lru_cache(None)
    def reach(x,n):
        return x==4 if not n else any(link(x,a) and reach(x^a,n-1) for a in H)
    def rec(x,n,w):
        if not reach(x,n):return None
        if n==0:return w if len(elimbasis(w))==m else None
        for a in H:
            if link(x,a):
                z=rec(x^a,n-1,w+[a])
                if z:return z
    for a,j in pairs:
        w=rec(1^a^j,t,[a,j]);assert w
        out={}
        for x in range(1,2**m):
            y=x
            for z in w:
                if not link(y,z):break
                y^=z
            else:out[x]=y
        assert out=={1:4}
        yield w
def make(m):
    t=m+4;A,J,H,pairs=protocol(m)
    sizes=walk(m,t-2,H,pairs)
    assert min(sizes)>0
    words=list(witnesses(m,t-2,H,pairs))
    whole,=walk(m,t,range(1,1<<m),[()])
    assert whole=={4:1075200,6:16862860541952}[m]
    axes=[1<<i for i in range(m)]
    table=[sum((link(a,x)&link(j,y))<<(m*u+v) for u,x in enumerate(axes) for v,y in enumerate(axes)) for a,j in pairs]
    columns=[sum((z>>i&1)<<h for h,z in enumerate(table)) for i in range(m*m)]
    b=elimbasis(columns)
    assert len(b)==len(pairs)
    singleton=[script(b,1<<i) for i in range(len(pairs))]
    for i,w in enumerate(singleton):assert reduce(xor,[columns[a] for a in w],0)==(1<<i)
    kind='fourteen' if m==4 else 'sixteen'
    src=json.loads(Path('../report-13/certificates/'+kind+'-matrix.json').read_text())
    for ids in trial(m)[2]:
        assert len(set(x for i in ids for x in src['edges'][i]))==2*len(ids)
    # Fixed pairs across second-letter classes for the hidden-mixture comparison.
    byJ=sorted(range(len(pairs)),key=lambda i:pairs[i][1])
    paired=list(zip(byJ[:len(pairs)//2],byJ[len(pairs)//2:]))
    assert all(pairs[i][1]!=pairs[j][1] for i,j in paired)
    print('rank',m,'full',whole,'restricted',sum(sizes),'per-prefix range',min(sizes),max(sizes),'row rank',len(b))
    save('stream'+str(m),dict(m=m,t=t,A=A,J=J,H=H,pairs=pairs,sizes=sizes,words=words,whole=whole,
              columns=columns,singleton=singleton,paired=paired,restricted=sum(sizes)))
if __name__=='__main__':
    for m in (4,6):make(m)
