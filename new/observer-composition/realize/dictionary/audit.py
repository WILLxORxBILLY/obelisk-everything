"""Finite audits. Bits i correspond to case i, coordinates pair as (0,1),(2,3)."""
from collections import Counter, deque
from itertools import product
from pathlib import Path
import hashlib, json, os, re, subprocess


def basis(values):
    pivots={}
    for v in values:
        w=v
        while w:
            p=w.bit_length()
            if p not in pivots:
                pivots[p]=w
                yield v
                break
            w^=pivots[p]


def rank(values):
    return len(list(basis(values)))


def anf(col,r):
    for i in range(r):
        for x in range(1<<r):
            if x>>i&1:
                col^=((col>>(x^(1<<i)))&1)<<x
    return col


def truth(case,fn):
    return sum((fn(x)&1)<<x for x in case)


def check(r):
    V=range(1<<r)
    full=(1<<len(V))-1
    read=[truth(V,lambda x:(x&a).bit_count()) for a in V]
    linear=[read[1<<i] for i in range(r)]
    def dual(a):
        return ((a&0x55)<<1)|((a&0xaa)>>1)
    obs=[read[dual(a)] for a in V]
    act=[tuple(x^a if obs[a]>>x&1 else 0 for x in V) for a in V]
    turns=[tuple(x^a if obs[a]>>x&1 else x for x in V) for a in V]
    # Close the full transformation monoid. No prior restriction to affine supports.
    start=tuple(V)
    queue=deque([start])
    words={start:()}
    accepts,restores,tests={},{},{}
    panels=0
    while queue:
        f=queue.popleft()
        w=words[f]
        for a in V:
            v=tuple(act[a][x] for x in f)
            if v not in words:
                words[v]=w+(a,)
                queue.append(v)
        for q,o in enumerate(obs):
            y=truth(V,lambda x:o>>f[x])
            tests.setdefault(y,(w,q))
        if not w or not any(f):continue
        S=[x for x in V if f[x]]
        C=sum(1<<x for x in S)
        accepts.setdefault(C,w)
        if all(f[x]==x for x in S):
            restores.setdefault(C,w)
        # Find independent all-one equations for this success set.
        eq=list(basis(v for v in read if C&v==C))
        c=len(eq)
        h=full
        for v in eq:h&=v
        assert c and h==C and len(S)==1<<(r-c)
        M=list(V)
        for a in w:
            M=[turns[a][v] for v in M]
        assert len(set(M))==len(V)
        assert all(f[x]==(M[x] if x in S else 0) for x in V)
        assert rank([full]+linear+[truth(V,lambda x:M[x]>>j) for j in range(r)])==r+1
        # Project onto every nonempty subset of the output coordinates.
        cols=[truth(V,lambda x:f[x]>>j) for j in range(r)]
        top=[sum(1<<z for z in V if z.bit_count()==c+1 and anfbit>>z&1)
             for anfbit in (anf(v,r) for v in cols)]
        for m in range(1,len(V)):
            y=[v for j,v in enumerate(cols) if m>>j&1]
            if not any(y):continue
            d=rank((f[x]^f[S[0]])&m for x in S)
            assert d==rank(v for j,v in enumerate(top) if m>>j&1)
            # The guard and d varying restrictions reconstruct every column.
            assert rank([h]+y)==d+1
            assert all(v in [h&u for u in read] for v in y)
            if d==0:assert all(v in (0,h) for v in y)
            if m==len(V)-1:assert c-1+d==r-1
            panels+=1
    # Generate affine flats independently by intersecting positive linear tests.
    flats=set()
    for v in read[1:]:
        flats|={v}|{v&u for u in flats}
    flats.discard(0)
    assert flats==set(accepts)==set(restores)==set(tests)-{0}
    census=Counter()
    allflat=[]
    for C in sorted(flats):
        normals=[a for a in V if obs[a]&C in (0,C)]
        c=rank(normals)
        iso=all((obs[a]>>b&1)==0 for a in normals for b in normals)
        assert len(accepts[C])==c and len(tests[C][0])==c-1
        assert len(restores[C])==c+1+int(iso and c%2==0)
        census[(c,iso,len(restores[C]))]+=1
        allflat.append(dict(mask=C,codim=c,isotropic=iso,
                            accept=accepts[C],restore=restores[C],compare=tests[C]))
    bank=Counter()
    # Every possible anchor menu (including empty, excluding zero) and all outputs.
    products=[[truth(V,lambda x:act[a][x]>>j) for j in range(r)] for a in V]
    for m in range(0,1<<(len(V)-1)):
        actors=[i for i in V if (m<<1)>>i&1]
        k=rank(actors)
        d=rank([full]+linear+[v for a in actors for v in products[a]])-r-1
        assert d==k*(2*r-k-1)//2
        bank[(k,d)]+=1
    # All partial assignments on the plane, plus all total predicates in rank 4.
    cases=0
    promises=product((-1,0,1),repeat=len(V)) if r==2 else product((0,1),repeat=len(V))
    for mark in promises:
        P=sum(1<<i for i,v in enumerate(mark) if v==1)
        N=sum(1<<i for i,v in enumerate(mark) if v==0)
        hull=full
        for v in read:
            if P&v==P:hull&=v
            if P&v==0:hull&=full^v
        feasible=not hull&(N|1)
        if r==2:assert feasible==any((v&P)==P and not (v&N) for v in tests)
        else:assert feasible==(P in tests)
        cases+=1
    if r==2:
        # Same word must answer a terminal bit and retain an earlier binary
        # obligation. Compare all maps with the affine survivor test.
        trials=0
        for E in range(full+1):
            for target in range(full+1):
                if target&~E:continue
                for G in range(full+1):
                    if G&~E:continue
                    trials+=1
                    direct=[]
                    for f,w in words.items():
                        if not any(truth(V,lambda x:o>>f[x])&E==target for o in obs):continue
                        if all(f[i]!=f[j] or not ((G>>i^G>>j)&1)
                               for i in V if E>>i&1 for j in V if E>>j&1):
                            direct.append(len(w))
                    criterion=[]
                    for C in flats|{full}:
                        if not any((v&E&C)==target for v in read):continue
                        reject=E&~C
                        if G&reject in (0,reject):criterion.append(r+1-C.bit_count().bit_length())
                    assert min(direct,default=None)==min(criterion,default=None)
        print('plane suffix obligations, all promised domains, binary target and future:',trials)
    print('r',r,'maps',len(words),'predicates',len(tests),'assignments',cases,'nonzero panels',panels)
    print('c, isotropic, restoring length -> count',dict(sorted(census.items())))
    print('menu rank, total cost -> menus',dict(sorted(bank.items())))
    return dict(rank=r,maps=len(words),flats=allflat,panels=panels,labels=cases,
                menus=[dict(k=k,cost=d,count=n) for (k,d),n in sorted(bank.items())])


def dictionary():
    data=json.loads(subprocess.check_output([os.environ['B'],'dict']))
    entries=data['payload']['result']['entries']
    tokens=[e['token'] for e in entries]
    lean=Path('upstream/ForceDictionary.lean').read_text().split('def token : DictWord')[1].split('def intrinsicChangeCost')[0]
    assert re.findall('=> "([a-z_]+)"',lean)==tokens
    assert len(entries)==len(set(tokens))==32
    assert [e['index'] for e in entries]==list(range(1,33))
    assert all(e['paid_change_cost']==int(e['token'] in ('change','branch','compose')) for e in entries)
    print('Native dictionary and Lean names agree, all 32 tokens. Intrinsic charge 1 for change, branch, compose.')
    return [dict(i=e['index'],token=e['token'],cost=e['paid_change_cost']) for e in entries]


def sources():
    root='1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/'
    names={'ForceDictionary.lean':('d92abba4',root+'ForceDictionary.lean',0,None),
           'Covers.def':('d92abba4',root+'UnifiedDots.lean',266,268),
           'Bridge.prefix':('e4a3ef1f','framework-20261223/checks/OblBridge.lean',0,119),
           'Guard.obl':('05c42853','new/entropy-geometric-frontier-20261228/gluing/Guard.obl',0,None)}
    for f,(rev,name,lo,hi) in names.items():
        expected=Path('upstream',f).read_bytes()
        print(hashlib.sha256(expected).hexdigest(),f)
        if os.environ.get('CHECK_REFS')=='1':
            ref=subprocess.check_output(['git','show',rev+':'+name]).splitlines(keepends=True)
            assert expected==b''.join(ref[lo:hi])


if __name__=='__main__':
    sources()
    d=dict(tokens=dictionary(),spaces=[check(r) for r in (2,4)])
    Path('evidence/data.json').write_text(json.dumps(d,sort_keys=True,separators=(',',':'))+'\n')
