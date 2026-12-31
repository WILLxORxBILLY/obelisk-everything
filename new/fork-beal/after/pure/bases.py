"""Adaptive exclusion in GF(8), explicit restricted circuits and adversarial replies."""
from itertools import product
from functools import reduce
from pathlib import Path
import sys,json
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'replace'))
from examples import Bank,parse,bits,gamma

def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        a<<=1
        if a&8:a^=11
        b>>=1
    return z
def dot(a,b):
    return reduce(int.__xor__,(mul(x,y) for x,y in zip(a,b)),0)
def eliminate(rows):
    piv={}
    for v in rows:
        for i in sorted(piv):
            v=[a^mul(v[i],b) for a,b in zip(v,piv[i])]
        if any(v):
            j=next(i for i,a in enumerate(v) if a)
            k=next(i for i in range(1,8) if mul(v[j],i)==1)
            piv[j]=[mul(k,a) for a in v]
    return piv
def annihilator(rows):
    piv=eliminate(rows)
    v=[0]*5
    v[next(i for i in range(5) if i not in piv)]=1
    for j in sorted(piv,reverse=True):v[j]=dot(v,piv[j])
    assert any(v) and all(not dot(v,x) for x in rows)
    return v
def choose(norms,used):
    # A nonzero product of affine forms remains nonzero iff each survives.
    def rec(x):
        if len(x)==4:
            return x if x not in used else None
        for z in range(8):
            y=x+(z,)
            if all(dot(row,(1,*y)) or any(row[len(y)+1:]) for row in norms):
                out=rec(y)
                if out is not None:return out
        return None
    y=rec(())
    assert y is not None and all(dot(v,(1,*y)) for v in norms)
    return y
def number(x):
    return int(''.join(bits(i,3) for i in x),2)
def circuit(wrong):
    k=Bank(19)
    a=k.gate
    # Keep the first twelve prefix references visible, even on restrictions.
    neg=[a(i) for i in range(19)]
    pats=[reduce(a,[i if int(b) else neg[i] for i,b in enumerate(bits(number(x),12))])
          for x in sorted(wrong)]
    idx=a(reduce(k.either,pats),reduce(a,neg[12:]))
    return k.ops,[20,19,idx]
def encode(ops,out,x=None):
    n=19 if x is None else 7
    def sub(j):
        if x is None:return j
        return n+int(bits(number(x),12)[j]) if j<12 else j-12
    ops=[[sub(j) for j in row] for row in ops]
    out=list(map(sub,out))
    A=sum(len(row)==2 for row in ops)
    T=len(ops)-A
    w=(n+1+A+T).bit_length()
    raw=''.join(gamma(i+1) for i in [n,A,T,2])+''.join(str(len(row)-1)+
        ''.join(bits(v,w) for v in row) for row in ops)+''.join(bits(i,w) for i in out)
    assert parse(raw,False)==(n,ops,out)
    V=n+4+A+T
    q=(V-1).bit_length()
    c=3+3*A+2*T+4
    L=len(gamma(V)+gamma(2)+gamma(c+1))+sum(j*(len(gamma(i+1))+i*(q+1))
        for i,j in enumerate((3,2*A+2*T+4,A),1))
    return dict(raw=raw,H=len(raw),A=A,T=T,V=V,c=c,L=L)
def evalbits(raw,i):
    n,ops,out=parse(raw,False)
    v=[*map(int,bits(i,n)),0,1]
    for g in ops:v.append(1-v[g[0]] if len(g)==1 else v[g[0]]&v[g[1]])
    assert v[out[0]]==1
    return 2*v[out[1]]+v[out[2]]
def run(wrong):
    ops,out=circuit(wrong)
    source=encode(ops,out)
    active=[[],[],[]]
    won=[0,0,0]
    steps=[]
    used=set()
    for turn in range(28):
        normals=[annihilator(group) for group in active]
        x=choose(normals,used)
        used.add(x)
        C=encode(ops,out,x)
        a,b=evalbits(C['raw'],0),evalbits(C['raw'],127)
        assert a==int(x in wrong) and b==0
        assert all(evalbits(C['raw'],j)==0 for j in range(1,128))
        # A legal extension on these queries. Read the last restricted input
        # reference to vary the nonzero omission when the two outputs agree.
        _,row,_=parse(C['raw'],False)
        code=row[11][0]-7
        assert code==(x[-1]&1)
        y=0 if a!=b else 1+code
        active[y].append([1,*x])
        assert len(eliminate(active[y]))==len(active[y])
        if len(active[y])==5:
            won[y]+=1
            active[y]=[]
        steps.append(dict(x=x,normal=normals,y=y,mixed=a,progress=[5*j+len(t)
            for j,t in zip(won,active)],restricted=C))
        if won[y]==2:
            return dict(source=source,steps=steps,U=sorted(wrong),returned=y)
    raise AssertionError('progress failed')
def main():
    points=list(product(range(8),repeat=4))
    basis={points[j] for j in (0,1,8,64,512)}
    p=run(basis)
    assert p['returned']!=0
    # Force the first ten *distinct adaptive* points to leak. The list is
    # fixed before writing the final source. Both complete bases are wrong.
    rows=[]
    bad=set()
    for i in range(10):
        x=choose([annihilator(rows),[1,0,0,0,0],[1,0,0,0,0]],bad)
        bad.add(x)
        rows.append([1,*x])
        if len(rows)==5:rows=[]
    r=run(bad)
    assert r['returned']==0 and len(r['steps'])==10
    for sample in (p,r):
        assert len(sample['U'])<16
        print('errors',len(sample['U']),'steps',len(sample['steps']),'returned',sample['returned'])
        for c in (sample['source'],sample['steps'][0]['restricted']):
            print('A T H V c L',*[c[k] for k in ('A','T','H','V','c','L')])
        print('sequence',''.join(str(t['y']) for t in sample['steps']))
    assert all((x==0 or x^1==0) for x in (0,1))
    # Every product of three nonzero affine polynomials on GF(8) leaves
    # at least five points, attained by distinct roots.
    hist=[0]*9
    args=list(product(range(8),repeat=2))[1:]
    masks=[sum(1<<x for x in range(8) if a^mul(b,x)) for a,b in args]
    for a,b,c in product(masks,repeat=3):hist[(a&b&c).bit_count()]+=1
    assert hist[5] and not sum(hist[:5])
    print('Univariate survivor histogram',hist)
    data=dict(good=p,reverse=r,hist=hist)
    path=here/'bases.json'
    s=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(s)
    assert path.read_text()==s
    print('PASS',len(s),'bytes. All 128 suffixes per visited restriction.')
if __name__=='__main__':main()
