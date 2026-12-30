"""Contract the native Trial and ReturnRead columns against packet laws.
Fresh draws use replacement. All arithmetic is exact."""
from collections import Counter
import contextlib,io,runpy,sys,json,subprocess,os,hashlib
from itertools import product
from pathlib import Path
from fractions import Fraction as F
if not __debug__: raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
work=Path(sys.argv[1]).resolve()
def values(src):
    p=subprocess.check_output([work/'target/debug/obelisk-lang','run',src],
            env=dict(os.environ,LEAN_PATH=str(work/'tree')),cwd=work)
    r=json.loads(p)['payload']
    print(src.name,r['input']['source_sha256'])
    assert hashlib.sha256(src.read_bytes()).hexdigest()==r['input']['source_sha256']
    assert r['result']['all_satisfied']
    return r['result']['values']
v=values(root/'Trial.obl')
u=values(root.parent/'fork'/'ReturnRead.obl')
test={}
for i,k in enumerate(zip(*(v[t] for t in 'before after fresh here there'.split()))):
    test[k]=v['plusA'][i]-v['minusA'][i]-v['plusB'][i]+v['minusB'][i]
ret={k:(-1)**u['answer'][i] for i,k in enumerate(zip(*(u[t] for t in 'abcduv')))}
assert len(ret)==64 and len(test)==32
with contextlib.redirect_stdout(io.StringIO()):
    packet=runpy.run_path(str(root.parent/'intrinsic'/'packet'/'check.py'))
    cap=runpy.run_path(str(root/'cap.py'))['checks']()[0]
vmap=packet['view']
flats=sorted(b for c,b in packet['classification'].values() if c==0)
assert Counter(flats)=={0:269,1:17}
words=range(4096)
profiles=sorted(set(vmap(w) for w in words))
def sign(w):return w.bit_count()%2
def evaluate(pair,gate):
    return sum(p*q*ret[a,b,c,d,f,g] for (a,b),p in pair.items()
               for (c,d),q in pair.items() for f in (0,1) for g in gate)/(2*len(gate))

def row(tag,weights,b,actions):
    # "weights" counts a flat. b counts one of eight curved records.
    n=sum(weights)+8*b
    p=[F(a,n) for a in weights+[b]*8]
    s=F(b,n)
    assert sum(p)==1 and min(p)>0
    power=lambda k:sum(x**k for x in p)
    α=power(2)
    h=power(3)-α**2
    assert h==sum(x*(x-α)**2 for x in p)
    pair={}
    for k in (1,2,3,4):
        out=Counter()
        for prob,f in zip(p,flats):
            out[f,f]+=prob**k
        for r in product([0,1],repeat=2):out[r]+=2*s**k
        pair[k]={r:x/power(k) for r,x in out.items()}
    M=evaluate(pair[1],[0,1])
    Z=evaluate(pair[1],[1])
    U=8*s
    d=abs(sum(a*(-1)**f for a,f in zip(p,flats)))
    assert 2*M==d*d+U and 4*Z==U**2
    residual=64*U-3*(2*M)**2
    g24=16*s**6/(power(2)*power(4))
    g33=16*s**6/power(3)**2
    assert (g24==g33)==(h==0)==(len(set(p))==1)
    assert g24<=g33
    print(tag,'M',M,'Z',Z,'shell residual',residual,'match covariance',h,'gate ratio',g24/g33)
    if tag=='two':
        assert pair[1]==pair[2] and pair[2]!=pair[3] and g24<g33
    penalty=sum(x*(x/α-1)**2 for x in p[:-8])
    # Fresh y and z. Conditional on y, global match has probability p[R(y)].
    # Group y by sign. Subtract the root's own record from the unmatched rows.
    total=Counter()
    local=[]
    for i,q in enumerate(p):
        row=Counter()
        for f in ([flats[i]] if i<len(flats) else [0,1]):
            for g in (0,1):
                row[f,g]+=q*(q if g else 1-q)/(1 if i<len(flats) else 2)
        total.update(row)
        local.append(row)
    def factor(i,x,y):
        return sum(test[x,y,f,k,g]*(local[i][f,g] if k else total[f,g]-local[i][f,g])
            for f,k,g in product([0,1],repeat=3))
    for label,act in actions.items():
        z=sum(q*factor(i,f,f)**2 for i,(q,f) in enumerate(zip(p,flats)))
        assert z==α**2*penalty
        piv=0
        counts=Counter()
        for w in words:
            y=act(w)
            assert act(y)==w and vmap(y)==vmap(w)
            x1,x2=sign(w),sign(y)
            assert ret[x1,x2,x1,x2,1,1]==(1 if x1!=x2 else -1)
            piv+=x1!=x2
            counts[286+profiles.index(vmap(w)),x1,x2]+=1
        z+=sum(s/512*c*factor(i,a,r)**2 for (i,a,r),c in counts.items())
        err=z/α**2
        assert err==penalty+U*(1-F(piv,4096))
        assert (err==0)==(piv==4096 and h==0)
        if label=='lift' and h==0:assert err==F(9,12544)
        print('  ',label,'pivots',piv,'normalized error',err)
    return M,Z,residual
acts={'odd':lambda x:x^3584,'even':lambda x:x^1536,'lift':cap.__getitem__}
assert row('raw',[1]*286,512,acts)[2]>0
point=row('context',[512]*286,512,acts)
assert point==(F(8,21),F(4,21609),0)
assert row('history',[4096]*286,512,acts)[2]<0
assert row('shift',[511,513]+[512]*284,512,acts)==point
row('two',[2,6]+[5]*284,5,acts)
print('PASS')
