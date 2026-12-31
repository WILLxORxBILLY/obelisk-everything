"""Exact channel thresholds. Printed clauses and all integer controls for PairFold-6-v1."""
import gzip,hashlib,itertools,json,math,sys,collections
from pathlib import Path
from fractions import Fraction as Q
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'lift'))
import pair,bridge
packet=json.loads((root/'aperture/runs.json').read_text())
S=packet['schedule']
def column(x):
    a=pair.observe(x,4)
    return pair.margins(x)[:-1]+[a[t-1][i] for t,i in S]
A=pair.transpose([column(x) for x in pair.ident(21)])
r,d,R=pair.reduce(A)
assert r==21 and d==-12 and pair.mul(R,A)==pair.ident(21)
unit=[]
for i,v in enumerate(pair.transpose(R)[11:]):
    den,row=pair.scaled([v])
    assert den=={7:3,9:4}.get(i,1) and math.gcd(*row[0])==1
    unit.append(row[0])
mass=lambda x:sum(abs(t) for t in x)//2
dot=lambda x,y:sum(a*b for a,b in zip(x,y,strict=True))
def search(mask):
    missing=[i for i in range(10) if not (mask>>i)&1]
    if not missing:return dict(at=None,nodes=0)
    basis=[unit[i] for i in missing]
    best=min(basis,key=mass)
    top=mass(best)
    nodes=0
    if top>2:
        assert 7 not in missing and 9 not in missing
        gs=[]
        coeff=[]
        lengths=[]
        for b in basis:
            alpha=[dot(b,v)/r for v,r in zip(gs,lengths)]
            v=[Q(x)-sum(c*g[j] for c,g in zip(alpha,gs)) for j,x in enumerate(b)]
            lengths.append(dot(v,v))
            assert lengths[-1]>0
            gs.append(v)
            coeff.append(alpha)
        # Vectors of smaller mass have squared norm at most (top-1)^2.
        z=[0]*len(basis)
        def visit(i,budget):
            nonlocal nodes,best
            nodes+=1
            if i<0:
                if not any(z):return
                v=[dot(z,c) for c in zip(*basis)]
                assert dot(v,v)<=(top-1)**2
                if mass(v)<mass(best):best=v
                return
            shift=sum((coeff[j][i]*z[j] for j in range(i+1,len(z))),Q())
            cap=budget/lengths[i]
            radius=1+math.isqrt(cap.numerator//cap.denominator)
            center=math.floor(-shift)
            for k in range(center-radius,center+radius+1):
                rem=budget-lengths[i]*(k+shift)**2
                if rem>=0:
                    z[i]=k
                    visit(i-1,rem)
        visit(len(z)-1,(top-1)**2)
    y=column(best)
    assert not any(y[:11]) and not any(v for i,v in enumerate(y[11:]) if mask>>i&1)
    assert sum(best)==0 and mass(best)>=2
    return dict(at=mass(best),nodes=nodes,step=best,delta=y[11:])
def literal(label,x,ids,good,bad):
    z=column(x)
    rows=list(range(11))+[11+i for i in ids]
    raw,ops=bridge.compile_equalities([A[i] for i in rows],[z[i] for i in rows])
    n,cs=bridge.parse(raw)
    outputs=[]
    for w in good:
        a=bridge.model(w,ops)
        assert bridge.check(cs,a)
        outputs.append(''.join(map(str,a)))
        a[-1]^=1
        assert not bridge.check(cs,a)
    for w in bad:assert not bridge.check(cs,bridge.model(w,ops))
    p=root/('held-'+label+'.gz')
    if '--write' in sys.argv:p.write_bytes(gzip.compress(raw.encode(),compresslevel=3,mtime=0))
    assert gzip.decompress(p.read_bytes()).decode()==raw
    return dict(name=label,c=len(cs),n=n,bits=len(raw),models=outputs,hash=hashlib.sha256(raw.encode()).hexdigest())
def run():
    census=[search(i) for i in range(1024)]
    profile=[]
    for mass0 in range(1,20):
        safe=[i for i,v in enumerate(census) if not v['at'] or v['at']>mass0]
        k=min(i.bit_count() for i in safe)
        plans=[i for i in safe if i.bit_count()==k]
        profile.append(dict(Q=mass0,k=k,masks=plans,count=len(safe)))
        print(mass0,k,len(safe),len(plans),plans[0])
    assert profile[1]['masks']==[640] and profile[-1]['masks']==[1023]
    # Independent two-atom audit, no trajectory conditioning.
    groups=collections.defaultdict(list)
    for u,v in itertools.combinations_with_replacement(range(21),2):
        z=[int(i==u)+int(i==v) for i in range(21)]
        a=column(z)
        groups[tuple(a[:11])].append([z,a[11:]])
    assert collections.Counter(map(len,groups.values()))=={1:161,2:35}
    pairs=[]
    for row in groups.values():
        if len(row)<2:continue
        (x,a),(y,b)=row
        diff=[j for j in range(10) if a[j]!=b[j]]
        assert set(diff)&{7,9}
        pairs.append(dict(x=x,y=y,a=a,b=b,diff=diff))
    for i in [7,9]:assert [i] in [p['diff'] for p in pairs]
    # Verify all aligned and crossed actual data against the independent forward map.
    for c in packet['cases']:
        assert any((c['aligned'],c['crossed']) in [(p['a'],p['b']),(p['b'],p['a'])] for p in pairs)
    w=next(c for c in packet['cases'] if c['name']=='24')
    sample=next(p for p in pairs if w['aligned']==p['a'] and w['crossed']==p['b'])
    x,y=sample['x'],sample['y']
    assert sample['diff']==[9]
    checks=[literal('full',x,range(10),[x],[y]),literal('two',x,[7,9],[x],[y]),literal('one',x,[7],[x,y],[])]
    print('PASS',sum(c['nodes'] for c in census),'lattice nodes',len(groups),'margins',len(pairs),'pairs')
    print([(c['name'],c['n'],c['c'],c['bits']) for c in checks])
    return dict(census=census,profile=profile,alternatives=pairs,cnf=checks)
if __name__=='__main__':
    s=json.dumps(run(),separators=(',',':'))+'\n'
    p=root/'lattice.json'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s
