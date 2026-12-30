"""Report 09 exact controls. Large asymptotic constants are never used as small controls."""
import itertools as it,sys,json,math,random
from pathlib import Path
from collections import Counter
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here))
from linear import compile_bank,Overflow
sys.path.insert(0,str(here.parent/'replace'))
from examples import Bank,sizes

def scan(B,en,w):
    s=[*map(int,w),0,1]
    for t in B.ops:s.append(1-s[t[0]] if len(t)==1 else s[t[0]]&s[t[1]])
    return s[en]

def mod(B,events,q):
    v=[B.n+1]+[B.n]*(q-1)
    a=B.gate
    for x in events:
        v=[B.either(a(a(x),v[i]),a(x,v[i-1])) for i in range(q)]
    return v

def orbits(n,r,d):
    out=[]
    for i in range(n//r):
        j=i^(d//r)
        if j<i:continue
        out.extend(range(i*r,(i+1)*r))
        if i!=j:out.extend(range(j*r,(j+1)*r))
    assert sorted(out)==list(range(n))
    return out

def circuit(n,r,S,j=None):
    q=len(S)
    order=list(range(n)) if j is None else orbits(n,r,S[j])
    B=Bank(n+1)
    v=mod(B,order,q)
    m=B.n
    for t,d in enumerate(S):
        if j is not None and t!=j:continue
        edges=[B.gate(i,i^d) for i in order if i<(i^d)]
        bit=mod(B,edges,3)[0]
        m=B.xor(m,B.gate(v[t],bit)) if j is None else bit
    g=B.n
    for l in range(0,n,r):
        a=order[l]
        for i in order[l+1:l+r]:a=B.gate(a,i)
        g=B.xor(g,a)
    e=B.xor(n,B.xor(g,m))
    if j is not None:e=B.gate(v[j],e)
    return B,e,order+[n]

def detail(w,n,r,S):
    x=list(map(int,w))
    j=sum(x[:n])%len(S)
    d=S[j]
    pairs=[[i,i^d] for i in range(n) if i<(i^d)]
    count=sum(x[i]*x[t] for i,t in pairs)
    blocks=[math.prod(x[i:i+r]) for i in range(0,n,r)]
    result=sum(blocks)%2^int(count%3==0)^x[n]
    return dict(seed=''.join(map(str,w)),j=j,shift=d,count=count,blocks=blocks,enabled=result)

def rank(arr):
    # Independent elimination on literal rows
    a=list(set(arr)-{0})
    i=0
    while a:
        t=max(a)
        a=list({min(x,x^t) for x in a}-{0})
        i+=1
    return i

def minor(n,r,S):
    B,en,order=circuit(n,r,S)
    try:compile_bank(B,en,order,cap=2)
    except Overflow as exc:gate,cut,rows,cols=exc.args
    else:raise AssertionError()
    matrix=[[scan(B,gate,x+y) for y in cols] for x in rows]
    assert rank([sum(t<<i for i,t in enumerate(row)) for row in matrix])==3
    return dict(gate=gate,cut=cut,rows=rows,cols=cols,matrix=matrix)

def counts(n,r,q,u):
    J=n*q+3*u
    a=3*J+u+4*q+n//r*(r-1)+3*(n//r)+6
    t=4*(J+q+n//r+2)
    return dict(**sizes(n+1,a,t),paid=J+u+q+n//r*(r-1),n=n,r=r,q=q,u=u)

def small():
    n,r,S=8,4,list(range(8))
    B,en,order=circuit(n,r,S)
    T,original=compile_bank(B,en,order)
    words=list(it.product(range(2),repeat=n+1))
    rows=[detail(w,n,r,S) for w in words]
    assert sum(t['enabled'] for t in rows)==256
    assert all(t['enabled']==T.eval(w)==scan(B,en,w) for t,w in zip(rows,words))
    out=[]
    for j in range(len(S)):
        b,e,o=circuit(n,r,S,j)
        gate,stats=compile_bank(b,e,o)
        for w,t in zip(words,rows):
            assert (t['enabled'] if t['j']==j else 0)==scan(b,e,w)==gate.eval(tuple(w[i] for i in o))
        hit=stats['hit']
        assert hit and scan(B,en,hit)==1
        a=sum(len(x)==2 for x in b.ops)
        out.append(dict(**stats,j=j,count=sum(t['enabled'] for t in rows if t['j']==j),
                        **sizes(n+1,a,len(b.ops)-a)))
    overflow=minor(n,r,S)
    empty,flags=compile_bank(B,en,[],fixed={i:1 if i==n else 0 for i in range(n+1)})
    assert flags['hit'] is None and not empty.eval(())
    hist=Counter()
    for mask in range(1<<n):
        A=[i for i in order if mask>>i&1]
        D=[i for i in order if i not in A]
        R=[0]*(1<<len(A))
        for w,t in zip(words,rows):
            row=sum(w[i]<<j for j,i in enumerate(A))
            col=sum(w[i]<<j for j,i in enumerate(D))
            R[row]|=t['enabled']<<col
        v=rank(R)
        hist[len(A),v]+=1
        if A==order[:len(A)]:assert original['final'][len(A)]==v
    cases=[tuple(map(int,t['hit'])) for t in out]
    src=B.encode(en,[(w,1) for w in cases]+[(w[:-1]+(1-w[-1],),0) for w in cases])
    c=counts(n,r,len(S),28)
    assert all(src[k]==v for k,v in c.items() if k in src)
    print('small H L clauses paid',src['H'],src['L'],src['c'],c['paid'])
    print('512 seeds x 9 circuits. 256 enabled. 256 unoriented cuts. 8 verified models + 8 reversals.')
    print('source ranks',original['final'],'guarded peak ranks',[max(t['peak']) for t in out])
    print('overflow',overflow,'empty restricted seed confirmed')
    return dict(source=src,original=original,stats=c,S=S,rows=rows,routes=out,
                hist=[[a,b,v] for (a,b),v in sorted(hist.items())],overflow=overflow)

def incidence():
    checks=[]
    for k in range(1,9):
        matrices=[[sum(int(((x&y).bit_count()+x.bit_count()-y.bit_count())%3==t)<<y
                   for y in range(1<<k)) for x in range(1<<k)] for t in range(3)]
        ranks=list(map(rank,matrices))
        # F4 = {0,1,w,w+1}. Square binary expansion of the linear map
        # on two copies of the input space. Multiplication by w cycles 1,w,w+1.
        l=1<<k
        rows=[]
        for a,b,c in zip(*matrices):
            rows.extend([(a|c)|((b|c)<<l),(b|c)|((a|b)<<l)])
        assert rank(rows)==2*l and sum(ranks)>=l
        checks.append(dict(k=k,ranks=ranks,binaryLift=2*l))
    print('three residue ranks, k=8',ranks,'F4 rank',l)
    return checks

def arbitrary():
    rng=random.Random(21817)
    N=0
    for i in range(120):
        n=rng.randrange(1,9)
        B=Bank(n)
        for j in range(20):
            a=n+2+j
            k,l=rng.randrange(a),rng.randrange(a)
            en=[lambda:B.gate(k),lambda:B.gate(k,l),lambda:B.xor(k,l)][rng.randrange(3)]()
        order=list(range(n))
        rng.shuffle(order)
        fixed={order.pop():rng.randrange(2) for _ in range(i%(n+1))}
        T,d=compile_bank(B,en,order,fixed=fixed)
        vals=[]
        for a in it.product(range(2),repeat=len(order)):
            seed=dict(zip(order,a))
            seed.update(fixed)
            v=scan(B,en,[seed[i] for i in range(n)])
            assert v==T.eval(a)
            vals.append(v)
            N+=1
        for j,r in enumerate(d['final']):
            m=1<<(len(order)-j)
            assert r==rank([sum(x<<k for k,x in enumerate(vals[i:i+m])) for i in range(0,len(vals),m)])
        assert bool(d['hit'])==any(vals)
        if d['hit']:assert scan(B,en,d['hit'])
    print('120 arbitrary DAG restrictions, all',N,'remaining seeds and all final ranks')

def retention(h,b,r):
    n=h*b*r
    B=Bank(n+1)
    g=n
    for i in range(h):
        f=B.n
        for j in range(b):
            w=(i*b+j)*r
            a=w
            for l in range(1,r):a=B.gate(a,w+l)
            f=B.xor(f,a)
        g=B.xor(g,f)
    e=B.gate(g)
    T,v=compile_bank(B,e,list(range(n+1)),cap=8)
    assert scan(B,e,v['hit'])==1
    a=h*b*(r+2)+3*h
    t=4*h*(b+1)+1
    assert len(B.ops)==a+t
    print('retention h b r max cut rank',h,b,r,max(v['peak']))
    return dict(**sizes(n+1,a,t),h=h,b=b,r=r,paid=h*b*(r-1),peak=max(v['peak']),hit=v['hit'])

def larger():
    n,r,S=32,4,[0,7,18,25]
    t=[]
    for j in range(len(S)):
        b,e,o=circuit(n,r,S,j)
        _,s=compile_bank(b,e,o)
        assert s['hit'] and scan(b,e,s['hit'])
        t.append(s)
    B,en,_=circuit(n,r,S)
    src=B.encode(en,[(tuple(map(int,x['hit'])),1) for x in t])
    print('33-bit ordered search hit on all 4 guarded routes, source H',src['H'])
    return dict(routes=t,S=S,source=src)

def run():
    arbitrary()
    return dict(small=small(),incidence=incidence(),retention=[
        retention(h,b,r) for h,b,r in [(1,2,2),(2,4,3),(4,4,4),(4,8,5)]],larger=larger())

if __name__=='__main__':
    p=here/'control.json'
    data=json.dumps(run(),separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(data)
    assert p.read_text()==data
    print('PASS')
