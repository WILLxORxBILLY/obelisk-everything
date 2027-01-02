"""Covers by odd four-flats. A short certificate suffices for exclusion."""
import sys,json
from itertools import combinations, product
from pathlib import Path
def spans(n=8,k=4):
    for piv in combinations(range(n),k):
        ranges=[]
        for i in piv:
            m=sum(1<<j for j in range(i)if j not in piv)
            ranges.append([(1<<i)|x for x in range(1<<i)if x&m==x])
        for basis in product(*ranges):yield piv,basis
def span(B):
    s=[0]
    for x in B:s+=[y^x for y in s]
    return s
def enumerate_all(f):
    cases=nodd=flats=0;seen={0};cover=[]
    v=[f.get(i,-1)for i in range(256)]
    for piv,B in spans():
        S=span(B)
        cases+=1
        good=[]
        for z in span([1<<i for i in range(8)if i not in piv]):
            w=0
            for x in S:
                y=v[x^z]
                if y<0:break
                w^=y
            else:
                if w:good.append(z)
        if good:
            nodd+=len(good);flats+=1
            if not seen.issuperset(S):
                seen.update(S);cover.append([good[0],*B])
    assert cases==200787
    return dict(planes=cases,odd=nodd,spaces=flats,certificate=cover,missing=sorted(set(range(256))-seen))
def inspect(f,L):
    out={}
    for i,(z,*B) in enumerate(L):
        S={0}
        for b in B:S|={b^y for y in S}
        assert len(B)==4 and len(S)==16
        assert sum(f[z^x] for x in S)%2
        for a in S:out.setdefault(a,i)
    return out
F=Path('odd.json')
D=json.loads(F.read_text())if '--write'not in sys.argv else {}
blocks=json.loads(Path('records.json').read_text())
if '--data'in sys.argv:
    for b in blocks:
        print(4**(1+b['sites']),len(b['words']))
        for x,y,*_ in b['words']:print(x,y)
    sys.exit()
for block in blocks:
    if block['sites']!=3:continue
    name=block['name'];f={x:y for x,y,*_ in block['words']}
    if '--write'in sys.argv:D[name]=enumerate_all(f)
    data=D[name];L=data['certificate'];covered=inspect(f,L)
    assert len(covered)==244 and sorted(set(range(256))-covered.keys())==data['missing']
    # Flip one sign on the first witness. Rechecking must fail locally.
    broken=f.copy();broken[L[0][0]]^=1
    try:inspect(broken,L)
    except AssertionError:pass
    else:raise AssertionError('even witness accepted')
    if '--all'in sys.argv:assert data==enumerate_all(f)
    print(name,'odd cosets',data['odd'],'directions spaces',data['spaces'],'certificate',len(L),'missed',len(data['missing']),'reversal rejected')
for b in blocks:
    if b['sites']!=4:continue
    z,*B={'Four':[432,589,515,115,29,400,606],'Link4':[345,283,572,425,418,438,795]}[b['name']]
    f={x:y for x,y,*_ in b['words']}
    S=span(B)
    w=sum(f[z^x]for x in S)
    assert len(set(S))==64 and w%2
    print(b['name'],'six-flat',z,B,'weight',w)
if '--write'in sys.argv:F.write_text(json.dumps(D,sort_keys=True,indent=1)+'\n')
