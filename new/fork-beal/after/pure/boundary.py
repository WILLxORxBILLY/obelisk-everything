"""Report 11. Literal disclosure, Walsh slices and shared-population circuits."""
from collections import Counter
from functools import reduce
from itertools import combinations, product
from math import comb
from pathlib import Path
import json,sys
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'replace'))
from examples import Bank,sizes,parse,bits,gamma

def serialize(bank,payload,words,expected):
    n=bank.n
    t=bank.encode(n+1,[])
    V=t['V']
    w,q=(V-2).bit_length(),(V-1).bit_length()
    raw=t['raw'][:-w]+bits(payload,w)
    assert parse(raw,False)==(n,bank.ops,[n+1,payload])
    _,cs=parse(t['cnf'],True)
    for clause in cs[-2:]:
        clause[1]=(payload+1,clause[1][1])
    cnf=gamma(V)+gamma(1)+gamma(len(cs)+1)+''.join(gamma(len(row)+1)+''.join(
        bits(i,q)+str(v) for i,v in row) for row in cs)
    assert len(cnf)==t['L'] and parse(cnf,True)==(V,cs)
    models={}
    for s in words:
        word=bits(s,n)
        v=[*map(int,word),0,1]
        for op in bank.ops:v.append(1-v[op[0]] if len(op)==1 else v[op[0]]&v[op[1]])
        out=expected(s)
        assert v[payload]==out
        model=[out]+v
        assert all(any(model[i]==a for i,a in row) for row in cs)
        model[0]^=1
        assert not all(any(model[i]==a for i,a in row) for row in cs)
        models[word]=str(out)+''.join(map(str,v))
    del t['cases']
    t.update(raw=raw,cnf=cnf,models=models)
    return t

def access(n,p,B):
    G=p+(p+1)*B*(n+1)
    return dict(n=n,p=p,B=B,G=G,**sizes(n,4*G+n*B-3,6*G+n*B-4))

def pair(b,n=4,p=2,B=2):
    # Two slots, common probes 0011 -> 1, 0100 -> 0. Use one active slot.
    assert B==2 and n==4
    at=4 if b else 3
    d=access(n,p,B)
    K=Bank(n)
    rawChoices=''
    def ip(bit,h):
        nonlocal rawChoices
        choices=[1]+[0]*(h-1)+[bit]+[0]*(h-1)
        rawChoices+=''.join(map(str,choices))
        u=[K.gate(n+1-c) for c in choices]
        return reduce(K.xor,[K.gate(x,y) for x,y in zip(u,u[h:])])
    out=ip(b,p)
    for flag,address in [(1,at),(0,0)]:
        match=ip(flag,p+1)
        for i,bit in enumerate(bits(address,n)):
            match=K.gate(match,K.gate(K.xor(i,ip(int(bit),p+1))))
        out=K.xor(out,match)
    rec=serialize(K,out,range(1<<n),lambda s:b^int(s==at))
    assert all(rec[k]==d[k] for k in ('A','T','H','V','c','L'))
    votes=[[int(rec['models'][bits(s^v,n)][0]) for v in (0,1,2)] for s in range(16)]
    assert all(r[0]==b for r in votes if len(set(r))==1)
    assert sum(len(set(r))==1 for r in votes)==13
    return dict(**rec,b=b,at=at,choices=rawChoices,votes=votes)

def walsh(h):
    # Distinct linear subspaces of equations by row span; all consistent right sides.
    size=1<<(2*h)
    ip=lambda x: ((x>>h)&x).bit_count()%2
    dims=[]
    last={(0,):()}
    for d in range(h+2):
        counts=Counter()
        for basis in last.values():
            cells={}
            for x in range(size):
                tag=tuple((x&v).bit_count()%2 for v in basis)
                cells.setdefault(tag,set()).add(ip(x))
            assert len(cells)==1<<d
            counts.update(''.join(map(str,sorted(s))) for s in cells.values())
        assert bool(counts['0'])==(d>=h) and bool(counts['1'])==(d>h)
        dims.append(dict(h=h,d=d,both=counts['01'],only0=counts['0'],only1=counts['1']))
        if d<=h:
            nxt={}
            for span,basis in last.items():
                for v in range(1,size):
                    if v not in span:
                        nxt[tuple(sorted(span+tuple(x^v for x in span)))]=basis+(v,)
            last=nxt
    return dims

def ball(n,t):
    return sum(comb(n,u) for u in range(min(t,n)+1))

def pop(p,j,f):
    N=(1<<p)-1
    h=(1<<j)-1
    n=N+f
    cnt=ball(N,h)
    k=f+cnt.bit_length()
    s=N-j-1
    return dict(n=n,p=p,j=j,f=f,h=h,k=k,errors=str(cnt<<f) if f<4000 else str(cnt)+' * 2^'+str(f),paid=s,excess=s+k+1-n,
        **sizes(n,13*(N-p)+p-j-1,16*(N-p)+3*(p-j-1)))

def family(p):
    # Slow unbounded radius, generous free field and strict square-root budget.
    j=max(1,p.bit_length()-2)
    N=(1<<p)-1
    f=(1<<(p//2))-ball(N,(1<<j)-1).bit_length()
    d=pop(p,j,f)
    assert d['k']**2<=d['n']<(d['k']+1)**2
    return d

def weight(p,j,f):
    z=pop(p,j,f)
    n=z['n']
    k=Bank(n)
    col=list(range(n-f))
    ys=[]
    for i in range(p):
        nextcol=[]
        while len(col)>1:
            a,b,c=[col.pop() for _ in range(3)]
            l=k.xor(a,b)
            r=k.xor(a,c)
            col.append(k.xor(l,c))
            nextcol.append(k.xor(a,k.gate(l,r)))
        ys.append(col[0])
        col=nextcol
    assert not col
    out=reduce(k.either,ys[j:])
    ans=lambda s:int((s>>f).bit_count()>z['h'])
    rec=serialize(k,out,range(1<<n),ans)
    assert all(rec[i]==z[i] for i in ('A','T','H','V','L','c'))
    errors=[s for s in range(1<<n) if not ans(s)]
    assert len(errors)==int(z['errors'])
    ranks=[]
    for t in range(n+1):
        mons=[s for s in range(1<<n) if s.bit_count()<=t]
        piv={}
        for s in errors:
            row=sum(1<<i for i,m in enumerate(mons) if m&s==m)
            while row:
                i=row.bit_length()
                if i not in piv:
                    piv[i]=row
                    break
                row^=piv[i]
        expected=sum(comb(n-f,i)*ball(f,t-i) for i in range(min(z['h'],t)+1))
        assert expected==len(piv)
        assert (len(mons)==expected)==(t<=z['h'])
        ranks.append([t,len(piv),len(mons)])
    return dict(**z,raw=rec['raw'],cnf=rec['cnf'],models=rec['models'],ranks=ranks)

def traces():
    # Any table of <=B answers extends to both backgrounds. Test every table and
    # every three-valued one-read target on two rows in the four-seed control.
    n=4
    legal=[tuple(b^(i==flip) for i in range(n)) for b in range(2) for flip in range(-1,n)]
    assert len(set(legal))==10
    targets=locks=defaults=0
    for i,j in product(range(n),repeat=2):
        for a,b,c,d in product([-1,0,1],repeat=4):
            rows=[((a,b)[w[i]],(c,d)[w[j]]) for w in legal]
            cols=[set(r)-{-1} for r in rows]
            targets+=1
            valid=[k for k,S in enumerate(cols) if len(S)==1]
            if not valid:
                defaults+=1
                continue
            k=valid[0]
            r=next(t for t,v in enumerate(rows[k]) if v!=-1)
            loc=(i,j)[r]
            group=[z for z,w in enumerate(legal) if w[loc]==legal[k][loc]]
            assert {int(sum(legal[z])>2) for z in group}=={0,1}
            assert all(cols[z]==cols[k] for z in group if z in valid)
            locks+=1
    return dict(targets=targets,locks=locks,defaults=defaults)

def main():
    pairdata=[pair(b) for b in [0,1]]
    for d in pairdata:
        print('Disclosure',d['b'],d['H'],d['L'],d['c'],'clauses. 13/16 unanimous')
    assert all({d['models'][bits(s,4)][0] for d in pairdata}=={str(v)} for s,v in ((3,1),(4,0)))
    assert pairdata[0]['choices'][:2]==pairdata[1]['choices'][:2]=='10'
    dimensions=[r for h in range(1,4) for r in walsh(h)]
    for r in dimensions:print('h d both zero-only one-only',*r.values())
    z=weight(3,1,1)
    assert z['paid']==5
    print('Weight',z['n'],z['h'],z['errors'],z['H'],z['L'],z['c'],'clauses',z['ranks'])
    check=traces()
    print('Target audit',check)
    data=dict(pair=pairdata,dimensions=dimensions,control=z,traces=check,
        costs=[access(n,n,n) for n in [16,24,36,49,64,81,100,121,144]],
        family=[family(p) for p in (12,16,20,24,28,32,36,40)])
    path=here/'boundary.json'
    s=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(s)
    assert s==path.read_text()
    print('PASS',len(s),'bytes. Flipped prefixes rejected on all controls.')
if __name__=='__main__':main()
