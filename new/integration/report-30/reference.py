"""Binary calibration subspaces by RREF in primal and dual, independently scored."""
import json
from pathlib import Path
from itertools import combinations,product
from collections import Counter
from native import put,fmt,run,logs
d=json.loads(Path('data/atlas.json').read_text());H=sorted(sum(d['grid'],[]));HH=set(H)
q=json.loads(Path('data/bank.json').read_text())['Q']
B=[[q[i]^q[j]^q[i^j] for j in range(256)] for i in range(256)]
def span(rows):
    s=[0]
    for a in rows:s+=[t^a for t in s]
    return s
def basis(rows):
    piv={};out=[]
    for x in rows:
        t=x
        while t:
            m=t.bit_length()
            if m not in piv:piv[m]=t;out.append(x);break
            t^=piv[m]
    return out
def spaces(k):
    for piv in combinations(range(8),k):
        slots=[(i,j)for i,p in enumerate(piv)for j in range(p+1,8)if j not in piv]
        for bits in range(1<<len(slots)):
            t=[1<<i for i in piv]
            for a,(i,j) in enumerate(slots):
                if bits>>a&1:t[i]|=1<<j
            yield t
def symp(g):return len(basis([sum(B[x][y]<<j for j,y in enumerate(g))for x in g]))
def census():
    cuts=[]
    for k in range(9):
        cnt=Counter();ranks=Counter();best=-1
        for rows in spaces(k):
            s=span(rows);n=sum(x in HH for x in s)
            cnt[n]+=1
            if n<best:continue
            if n>best:ranks=Counter();best=n
            fix=sorted(HH.intersection(s))
            b=basis(fix);r=symp(b)
            if not ranks or r<min(ranks):witness=b
            ranks[r]+=1
        assert len(witness)==k
        cuts.append(dict(k=k,hist=dict(cnt),best=best,ranks=dict(ranks),basis=witness,r=min(ranks),
            factor=1<<(min(ranks)//2),score=100+best))
    return cuts
def audit(cuts):
    # An optimum can always be spanned by hidden rows if these increase strictly.
    # Verify a common program with forward-only calibration controls.
    for t in cuts:
        b=t['basis'];k=len(b)
        dual=[next(y for y in range(256)if all(B[x][y]==int(i==j)for j,x in enumerate(b))) for i in range(k)]
        t['dual']=dual
        s=set(span(b));assert len(s&HH)==t['best']
        assert len({tuple(B[x][z]for x in b)for z in range(256)})==1<<k
        for z in range(256):
            a=z
            for x,y in zip(b,dual):
                if B[x][z]:a^=y
            assert all(not B[x][a]for x in s)
        assert all(sum(x in s for x in l['g'])in (0,1,3) for l in d['lines'])
        assert len([x for x in s if all(not B[x][y]for y in b)])*t['factor']**2==len(s)
    assert all(t['best']<u['best'] for t,u in zip(cuts,cuts[1:]))
    # Independent Walsh inversion from the annihilator. Each nonconstant character counts flips.
    chars=[sum((-1)**B[x][y] for y in H) for x in range(256)]
    for t in cuts:
        vals=Counter(sum(chars[x]for x in span(a))//(1<<(8-t['k'])) for a in spaces(8-t['k']))
        assert vals==t['hist']
    return Counter((100-x)//2 for x in chars)
def native(cuts):
    b=cuts[-1]['basis'];s=['model Reference { case 256 }']
    # Start with no observations. Pick the first query splitting a remaining fibre.
    g=[];num=1
    for x in H:
        n=len({tuple(B[z][y]for z in g+[x])for y in range(256)})
        if n>num:g.append(x);num=n
    assert g==b and num==256
    for i,x in enumerate(g):s.append(f'read t{i} = '+fmt(B[x]))
    s.append('read relative = '+fmt(range(256)))
    for skip in [-1]+list(range(8)):
        rec=fmt('t'+str(i)for i in range(8)if i!=skip)
        s.append(('prove'if skip<0 else 'refute')+' covers('+rec+',relative)')
    s+=['read common = other(t0,t0)','prove force(common,0,t0,"free")','prove force(t0,0,common,0)']
    run('Reference',s)
cuts=census();weights=audit(cuts);native(cuts)
print([(x['best'],x['ranks'],x['basis'])for x in cuts],weights)
put('data/reference.json',json.dumps(dict(cuts=cuts,weights=weights,logs=logs),sort_keys=True,indent=1)+'\n')
