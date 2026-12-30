"""Exact finite controls. No search for exceptional inputs or assumed oracle."""
from itertools import combinations, product
from pathlib import Path
from math import factorial, comb
import sys, json

ROOT = Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent/'witness'))
from scale.scale import gamma, encode, decode

def ordered(n, k, cs):
    w=(n-1).bit_length()
    literal=lambda i,b: (format(i,f'0{w}b') if w else '') + str(b)
    return gamma(n)+(gamma(k) if k else '')+gamma(len(cs)+1)+''.join(
        gamma(len(c)+1)+''.join(literal(*l) for l in c) for c in cs)

def check_model(cs,a):
    return all(any(a[i]==b for i,b in c) for c in cs)

def guard(n,plain,pin):
    cs=[[(0,1)]]+[[(1,0)]+[(2+i,b) for i,b in c] for c in plain]+([[(1,1)]] if pin else [])
    h=ordered(n+2,1,cs)
    assert h==encode(n+2,cs) and (n+2,cs)==decode(h)
    return dict(bits=h,C=len(cs),V=n+2,L=sum(map(len,cs)))

def lengths(v):
    # Uncommitted plain source has no prefix field.
    g=[[(i,1)] for i in range(v)]+[[(0,0)]]
    source=ordered(v,None,g)
    d=len(source)
    masked=g+[[(v,1)],[(v,0)]*d]
    a=guard(v,g,True)
    b=guard(v+1,masked,True)
    pair=gamma(2)+a['bits']+b['bits']
    assert len(pair)==3+len(a['bits'])+len(b['bits'])
    return dict(v=v,n=d,source=source,committed=pair,H=len(pair),C=a['C']+b['C'],L=a['L']+b['L'],
                one=d-1,free=d,rank_exponent=d)

def density(v):
    g=[[(i,1)] for i in range(v)]
    rows=[]
    for failure in [0,1]:
        plain=g+[[(v-1,1-failure)]]
        a=guard(v,plain,False)
        b=guard(v,plain,True)
        cnt=1-failure
        # Full assignment encodings. With x=1 fixed, s and the v old bits are free.
        counts=[2**v+cnt,cnt]
        if v<=9:
            for F,n in zip([a,b],counts):
                count=sum(check_model(decode(F['bits'])[1],(1,*u)) for u in product((0,1),repeat=v+1))
                assert n==count
        rows.append(dict(base=a,fixed=b,counts=counts,den=2**(v+1)))
    assert len(rows[0]['fixed']['bits'])==len(rows[1]['fixed']['bits'])
    return rows

def colors(l,q,j):
    # k=2 and three possible colors. Circuit constants and output normalization
    # are kept even if the enabled wires are easy to read.
    assert 1<=q<=2**(l-1) and 0<=j<3
    z,o=l+2,l+3
    cs=[[(z,0)],[(o,1)]]
    ops=[]
    def gate(a,b=None):
        i=l+4+len(ops)
        if b is None:
            cs.extend([[(a,1),(i,1)],[(a,0),(i,0)]])
        else:
            cs.extend([[(i,0),(a,1)],[(i,0),(b,1)],[(a,0),(b,0),(i,1)]])
        ops.append((a,b))
        return i
    def both(xs):
        h=xs[0]
        for y in xs[1:]:
            h=gate(h,y)
        return h
    nots=[gate(2+i) for i in range(l)]
    neq=[]
    for seed in range(q):
        code=format(seed,f'0{l}b')
        neq.append(gate(both([2+i if b=='1' else nots[i] for i,b in enumerate(code)])))
    enable=both(neq)
    cs.append([(enable,1)])
    for i,b in enumerate(format(j,'02b')):
        wire=[z,o][int(b)]
        cs.extend([[(i,0),(wire,1)],[(i,1),(wire,0)]])
    V=l+4+len(ops)
    a,b=q*l-1,l+q
    assert len(ops)==a+b
    assert len(cs)==3*a+2*b+7 and sum(map(len,cs))==7*a+4*b+11
    enc=ordered(V,2,cs)
    models=[]
    for seed in range(2**l):
        s=list(map(int,format(seed,f'0{l}b')))
        for u in range(4):
            x=[u//2,u%2,*s,0,1]
            for left,right in ops:
                x.append(1-x[left] if right is None else x[left]*x[right])
            assert len(x)==V
            ok=check_model(cs,x)
            assert ok==(u==j and seed>=q)
            if ok:
                models.append(''.join(map(str,x)))
    if V<=12:
        assert len(models)==sum(check_model(cs,x) for x in product(range(2),repeat=V))
    return dict(l=l,q=q,j=j,a=a,b=b,V=V,C=len(cs),L=sum(map(len,cs)),H=len(enc),
                encoding=enc,models=models,probed=list(range(q)))

def palettes():
    records=[]
    for l in range(1,6):
        for q in range(1,2**(l-1)+1):
            rr=[colors(l,q,j) for j in range(3)]
            assert len({f['H'] for f in rr})==1
            records+=rr
    for N in [2,4,8]:
        u=set(range(N))
        for t in range(N+1):
            for Q in combinations(u,t):
                missed=any(set(Q).isdisjoint(T) for T in combinations(u,N//2))
                assert missed==(t<=N//2)
    return records

def arms(d):
    N=d+1
    b=(N-1).bit_length()
    e=(2*d-1).bit_length()
    idx=lambda t:format(t,f'0{b}b')
    rows=[]
    for i in range(1,N):
        rows.extend([(2*i-2,i,[0,i]),(2*i-1,0,[i])])
    enc=gamma(N)+2*gamma(2*d)+gamma(2)+gamma(1)+idx(0)
    for a,t,S in rows:
        enc+=format(a,f'0{e}b')+idx(t)+gamma(len(S))+''.join(map(idx,S))
    assert len(enc)==len(gamma(N))+2*len(gamma(2*d))+4+b+2*d*e+5*d*b+4*d
    def ok(v,R):
        return all(sum(v[i] for i in S)<=R*v[t] for _,t,S in rows)
    good=[]
    for ys in product((1,2,3),repeat=d):
        v=(1,*ys)
        assert not ok(v,1)
        if ok(v,2):
            assert max(v)<=2
            good.append(v)
    assert len(good)==2**d
    H=factorial(N)*2**N
    return dict(d=d,N=N,rows=rows,encoding=enc,size=len(enc),V=good,H=H,maxbits=N*H.bit_length())

def diagonal():
    # Concrete layout with independent variables and no shared suffixes.
    # Inputs are finite controls. No missed source is identified here.
    g=[[(0,1)],[(0,0)]]
    F=[ [[(0,1)],[(0,1)]], [[(0,0)],[(0,1)]], g, [[(0,0)],[(0,0)]] ]
    # First and last are positive, second is the designated L, third is diagonal.
    rows=[]
    for f in F:
        pair=g+[[(1,b) for _,b in c] for c in f]
        parts=[]
        for p in [False,True]:
            a=guard(1,g,p)
            b=guard(2,pair,p)
            cs=decode(b['bits'])[1]
            models=[''.join(map(str,u)) for u in product(range(2),repeat=4) if check_model(cs,u)]
            parts.append(dict(bits=gamma(2)+a['bits']+b['bits'],second_models=models))
        rows.append(dict(tag=ordered(1,None,f),parts=parts))
    assert all([z['second_models'] for z in r['parts']]==[z['second_models'] for z in rows[0]['parts']] for r in rows)
    sets=[[1],[2],[1,2]]
    tables=[]
    for table in product(sets,repeat=4):
        marks=[int(b in opts) for b,opts in zip([2,1,2,2],table)]
        tables.append(dict(sets=table,flags=marks))
    misses=[i for i,r in enumerate(tables) if not any(r['flags'])]
    assert len(misses)==1 and tables[misses[0]]['sets']==([1],[2],[1],[1])
    return dict(rows=rows,tables=tables,misses=misses)

def sensitivity():
    out=[]
    for m in range(2,9):
        # Every sound nonempty subset at each cut, then exclude that cut.
        ranks=range(1,m+1)
        choices=[]
        for r in ranks:
            keep=[list(s) for k in ranks for s in combinations(ranks,k) if r not in s]
            assert len(keep)==2**(m-1)-1
            choices.append(keep)
        for tag in choices[0]:
            for i in tag:
                assert i>=2 and all(i not in s for s in choices[i-1])
        out.append(dict(m=m,allowed=choices))
    return out

def orbit(d):
    v=2*d+1
    cs=[[(0,1)]]+[[(1+i,b),(1+i+d,b)] for b in (1,0) for i in range(d)]
    encoded=ordered(v,1,cs)
    assert decode(encoded)==(v,cs)
    assert len(encoded)==len(gamma(v))+1+len(gamma(2*d+2))+3+(v-1).bit_length()+1+2*d*(3+2*(1+(v-1).bit_length()))
    models=['1'+format(i,f'0{d}b')+format((2**d-1)^i,f'0{d}b') for i in range(2**d)]
    assert all(check_model(cs,list(map(int,x))) for x in models)
    if d<=6:
        assert models==[''.join(map(str,a)) for a in product(range(2),repeat=v) if check_model(cs,a)]
    sizes=[]
    for s in range(d+1):
        orbit={tuple(sorted(x^h for x in range(2**s))) for h in range(2**d)}
        assert len(orbit)*2**s==len(models)
        sizes.append([2**s,len(orbit)])
    return dict(d=d,C=len(cs),V=v,encoding=encoded,models=models,trade=sizes)

def write(name,s):
    file=ROOT/name
    if '--write' in sys.argv:
        file.write_bytes(s.encode())
    assert file.read_bytes()==s.encode(),name

n=json.loads((ROOT/'native/fixtures.json').read_bytes())
a=palettes()
c=[arms(d) for d in range(1,9)]
s=[lengths(v) for v in [1,2,3,4,6,8,12,16,24,32,48,64]]
diag=diagonal()
data=dict(orbits=[orbit(d) for d in range(1,9)],native=n,arms=c,colors=a,cost=s,diag=diag,sensitivity=sensitivity(),
          guard=[density(v) for v in [1,2,3,4,5,6,7,8,9,12,16,20,24,28,32]])
payload=json.dumps(data,separators=(',',':'))
write('atlas.json',payload+'\n')
write('atlas.html',(ROOT/'template.html').read_text().replace('@@DATA@@',payload))
print('PASS',len(a),'colour CNFs,',sum(len(z['models']) for z in a),'witnesses and all queried subsets through 8 seeds.')
print('PASS',len(c),'capacity tables,',sum(len(z['V']) for z in c),'accepted vectors, radix-one reversals.')
print('PASS',len(s),'ordered cost layouts, 30 sparse-density controls, 81 multivalued tables with one unmarked, m=2..8.')
print('PASS 8 swap families, 510 model indices and 44 sharp power-of-two bounds.')
