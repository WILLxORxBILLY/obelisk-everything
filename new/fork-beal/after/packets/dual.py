"""Exact fixed-interface LP and a syntax-visible subspace defeating every raw d-local weight."""
from pathlib import Path
from itertools import product,combinations
from fractions import Fraction as F
import math,sys,json
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from quadratic import Bank,source,modulus,product as fm,parse,evaluate

def code(h,d):
    b=(h-1).bit_length()
    f=modulus(b)
    cols=[]
    for x in range(h):
        z=1
        row=0
        for i in range(d):
            row+=sum((fm(1<<j,z,f)&1)<<(i*b+j) for j in range(b))
            z=fm(z,x,f)
        cols.append(row)
    # Discover a generating list of parity checks on the h bits.
    A={}
    H=[]
    for i,x in enumerate(cols):
        s=1<<i
        while x and x.bit_length() in A:
            y,w=A[x.bit_length()]
            x^=y
            s^=w
        if x:A[x.bit_length()]=x,s
        else:H.append(s)
    assert len(H)+len(A)==h and len(A)<=b*d
    B=Bank(h)
    en=h+1
    for s in H:
        z=h
        for i in range(h):
            if s>>i&1:z=B.xor(z,i)
        en=B.gate(en,B.gate(z))
    return B,en,cols,H

def local():
    from quadratic import Extract
    tests=[]
    for n,k,h,d in [(81,27,52,4),(256,64,190,7)]:
        B,en,cols,H=code(h,d)
        assert (h-1).bit_length()*d<k
        p=Extract(B.encode(en,[])['raw'],False)
        p.eqs=[e for e in p.eqs if e]
        assert not p.opaque and len(p.eqs)==len(H)
        # Read two independent check supports from the *printed* syntax.
        rows=[sum(m for m in eq if m.bit_count()==1) for eq in p.eqs]
        assert set(rows)==set(H) and rows[0] and rows[1] and rows[0]!=rows[1]
        from quadratic import Slots
        p.eqs=p.eqs[:2]
        s=Slots(p,2)
        path=s.choose()
        assert s.cap('')==2**(h-2) and not evaluate(h,B.ops,en,path['seed'])
        z=source(B,en,n-h)
        tests.append(dict(n=n,h=h,k=k,d=d,rank=h-len(H),H=z['H'],clauses=B.encode(en,[])['c'],
                          checks=[str(r) for r in rows[:2]],seed=path['seed']))
    # Independent finite control over all projections, including the threshold reversal
    # The first dependent subset can be larger than d.
    B,en,C,H=code(12,3)
    seeds=[format(x,'012b') for x in range(4096)]
    support=[x for x in seeds if evaluate(12,B.ops,en,x)]
    for j in range(1,13):
        for I in combinations(range(12),j):
            cells={tuple(x[i] for i in I) for x in support}
            if len(cells)<1<<j:break
        else:continue
        break
    assert j>3
    return dict(cases=tests,tiny=dict(h=12,d=3,size=len(support),firstDefect=j,indices=I))

def optimum(rhs,target):
    # LP primal columns (1, three feature bits), dual >= target.
    cols=[(1,*z) for z in product((0,1),repeat=3)]
    def solve(A,b):
        R=[[F(w) for w in (*a,t)] for a,t in zip(A,b)]
        for i in range(4):
            k=next((k for k in range(i,4) if R[k][i]),None)
            if k is None:return
            R[i],R[k]=R[k],R[i]
            R[i]=[x/R[i][i] for x in R[i]]
            for k in range(4):
                if k!=i:R[k]=[x-R[k][i]*y for x,y in zip(R[k],R[i])]
        return [r[-1] for r in R]
    for J in combinations(range(8),4):
        A=[cols[i] for i in J]
        y=solve(A,[target[i] for i in J])
        if y is None or any(sum(a*b for a,b in zip(c,y))<w for c,w in zip(cols,target)):continue
        p=solve(zip(*A),rhs)
        if min(p)>=0:
            dist=[p[J.index(i)] if i in J else F(0) for i in range(8)]
            assert sum(a*b for a,b in zip(rhs,y))==sum(a*b for a,b in zip(dist,target))
            return y,dist
    raise AssertionError
def compile_upper(raw):
    h,ops,(w,_)=parse(raw,False)
    sup=[{i} for i in range(h)]+[set(),set()]
    for t in ops:sup.append(set.union(*(sup[j] for j in t)))
    left,opaque=ops[w-h-2]  # required AND. Drop second requirement.
    leaves=[]
    seen=set()
    def inspect(j):
        if j in seen:return
        seen.add(j)
        if len(sup[j])<=5:
            if j not in leaves:leaves.append(j)
        else:
            for i in ops[j-h-2]:inspect(i)
    inspect(left)
    assert len(leaves)==3
    def table(word):
        v=dict(zip(leaves,word))
        def walk(j):
            if j in v:return v[j]
            t=ops[j-h-2]
            v[j]=1-walk(t[0]) if len(t)==1 else walk(t[0])*walk(t[1])
            return v[j]
        return walk(left)
    target=list(map(table,product((0,1),repeat=3)))
    def weights(v):
        for j in leaves:
            I=sorted(i for i in sup[j] if i>=len(v))
            vals=list(map(int,v))+[0]*(h-len(v))
            count=0
            for row in product((0,1),repeat=len(I)):
                for i,b in zip(I,row):vals[i]=b
                count+=evaluate(h,ops,j,vals)
            yield F(count,1<<len(I))
    rhs=[1,*weights('')]
    dual,primal=optimum(rhs,target)
    def cap(v):
        M=1<<(h-len(v))
        return min(M,math.floor(M*sum(x*y for x,y in zip(dual,[1,*weights(v)]))))
    v=''
    while len(v)<h:
        a,b=cap(v+'0'),cap(v+'1')
        assert a+b<=cap(v)<1<<(h-len(v))
        v+='0' if a<1<<(h-len(v)-1) else '1'
    assert cap(v)==0 and evaluate(h,ops,w,v)==0
    return dict(raw=raw,leaves=leaves,target=target,primal=list(map(str,primal)),
                rhs=list(map(str,rhs)),dual=list(map(str,dual)),U=str(cap('')),seed=v)

def fractional():
    h=52
    B=Bank(h)
    g=B.gate
    def feature(j):
        # 000xx or 00100
        return g(g(g(j),g(j+1)),B.either(g(j+2),g(g(j+3),g(j+4))))
    a,b,c=map(feature,(0,5,10))
    maj=B.either(B.either(g(a,b),g(a,c)),g(b,c))
    z=h+1
    for i in range(15,h):z=g(z,g(i))
    en=g(maj,z)
    result=compile_upper(B.encode(en,[])['raw'])
    assert result['dual']==['0','1/2','1/2','1/2'] and int(result['U'])==15<<46
    result.update(H=source(B,en,29)['H'],marks=3*5*5*27+5**3)
    return result

if __name__=='__main__':
    doc=dict(local=local(),fraction=fractional())
    path=root/'dual.json'
    s=json.dumps(doc,indent=2)+'\n'
    if '--write' in sys.argv:path.write_text(s)
    assert s==path.read_text()
    print('PASS',doc['local'])
    print('PASS', {k:v for k,v in doc['fraction'].items() if k!='raw'})
