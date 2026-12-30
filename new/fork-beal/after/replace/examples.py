"""Exact encoders and reproducible witness tests. No ambient imports needed except syntax.py."""
import itertools as it
import json, hashlib, gzip, sys
from pathlib import Path
from math import comb
from fractions import Fraction
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here))
from syntax import gamma,g,bits,parse,data as syntax_data

def sizes(N,A,T):
    V=N+3+A+T
    r=(V-2).bit_length()
    H=sum(g(i+1) for i in [N,A,T,1])+A+T+r*(2*A+T+2)
    m=[3,2*A+2*T+2,A]
    c=sum(m)
    L=g(V)+1+g(c+1)+sum(a*(g(i+1)+i*(1+(V-1).bit_length())) for i,a in enumerate(m,1))
    return dict(N=N,A=A,T=T,V=V,H=H,L=L,c=c)

class Bank:
    def __init__(self,n):
        self.n=n
        self.ops=[]
    def gate(self,*ws):
        dest=self.n+2+len(self.ops)
        assert all(0<=w<dest for w in ws)
        self.ops.append(list(ws))
        return dest
    def either(self,x,y):
        a=self.gate
        return a(a(a(x),a(y)))
    def xor(self,x,y):
        a=self.gate
        return a(a(a(x,y)),a(a(a(x),a(y))))
    def encode(self,en,tests,big=False):
        n=self.n
        a=sum(len(q)==2 for q in self.ops)
        b=len(self.ops)-a
        z=sizes(n,a,b)
        V=z['V']
        w=(V-2).bit_length()
        out=[en,n+1]
        raw=''.join(gamma(x+1) for x in [n,a,b,1])+''.join(str(len(t)-1)+''.join(bits(i,w) for i in t)
                for t in self.ops)+''.join(bits(x,w) for x in out)
        assert len(raw)==z['H'] and parse(raw,False)==(n,self.ops,out)
        cs=[[(n+1,0)],[(n+2,1)],[(en+1,1)]]
        for i,op in enumerate(self.ops):
            x,t=op[0]+1,i+n+3
            if len(op)==1:
                cs.extend([[(x,0),(t,0)],[(x,1),(t,1)]])
            else:
                y=op[1]+1
                cs.extend([[(t,0),(x,1)],[(t,0),(y,1)],[(x,0),(y,0),(t,1)]])
        cs.extend([[(0,0),(n+2,1)],[(0,1),(n+2,0)]])
        q=(V-1).bit_length()
        cnf=gamma(V)+gamma(1)+gamma(len(cs)+1)+''.join(gamma(len(row)+1)+''.join(
            bits(i,q)+str(v) for i,v in row) for row in cs)
        assert len(cs)==z['c'] and len(cnf)==z['L'] and parse(cnf,True)==(V,cs)
        cases=[]
        for seed,enabled in tests:
            v=[*seed,0,1]
            for t in self.ops:
                v.append(1-v[t[0]] if len(t)==1 else v[t[0]]&v[t[1]])
            assert v[en]==enabled
            for b0 in range(2):
                model=[b0]+v
                assert all(any(model[i]==value for i,value in row) for row in cs)==bool(b0 and enabled)
            cases.append(dict(seed=''.join(map(str,seed)),enabled=int(enabled),
                              model=''.join(map(str,model)) if enabled else None))
        if big:
            for name,stream in [('raw',raw),('cnf',cnf),('cases',json.dumps(cases,separators=(',',':')))]:
                p=here/('walsh16.'+name+'.gz')
                if '--write' in sys.argv:
                    p.write_bytes(gzip.compress(stream.encode(),compresslevel=6,mtime=0))
                assert gzip.decompress(p.read_bytes())==stream.encode()
                z[name+'Digest']=hashlib.sha256(stream.encode()).hexdigest()
            z.update(cases=[c['seed'] for c in cases])
        else:
            z.update(raw=raw,cnf=cnf,cases=cases)
        return z

def gip(b,h):
    N=h*b+1
    B=Bank(N)
    g0=N-1
    for i in range(b):
        t=i
        for j in range(1,h):
            t=B.gate(t,j*b+i)
        g0=B.xor(g0,t)
    def good(seed):
        return sum(all(seed[j*b+i] for j in range(h)) for i in range(b))%2==seed[-1]
    v=B.encode(B.gate(g0),((x,good(x)) for x in it.product(range(2),repeat=N)))
    assert v['A']==b*(h+2) and v['T']==4*b+1
    assert sum(q['enabled'] for q in v['cases'])==2**(N-1)
    v.update(b=b,h=h)
    return v

def capacity(b,f):
    cells=[]
    for s in range(b+1):
        for w in range(2*b+2):
            n=0
            if w and w+s>=b+1:
                j=min(b-s,w-1-(b-s))
                for row in f['cases']:
                    a=row['seed']
                    x,y,z=a[:b],a[b:2*b],int(a[-1])
                    d=[int(u)*int(v) for u,v in zip(x,y)]
                    if '1' not in x[s+j:] and (z^sum(d[:s])%2)==sum(d[s:s+j])%2:
                        assert row['enabled']
                        n+=1
                assert n==min(1<<(2*b),1<<(2*s+w-1))
            cells.append([s,w,n])
    return cells

def fwht(v):
    step=1
    while step<len(v):
        for i in range(0,len(v),2*step):
            for j in range(i,i+step):
                v[j],v[j+step]=v[j]+v[j+step],v[j]-v[j+step]
        step*=2
    return v

def dual(b,f):
    n=1<<(2*b+1)
    v=[2*r['enabled']-1 for r in f['cases']]
    coeff=fwht(v.copy())
    assert all(c==(0 if i%2==0 else (-1)**(((i>>(b+1))&(i>>1)).bit_count())*(1<<(b+1))) for i,c in enumerate(coeff))
    assert fwht(coeff.copy())==[n*t for t in v]
    a=1<<b
    minor=coeff.copy()
    minor[0]+=n
    assert sum(abs(x) for x in minor)==(1+a)*n
    err=fwht([1+a-a*(1-t) for t in v])
    assert max(map(abs,err))==n and err[0]==n
    return dict(den=1+a,num=1,count=sum(c!=0 for c in coeff),max=max(coeff),hist=[[k,coeff.count(k)] for k in sorted(set(coeff))])

def planes(n):
    # Independent exhaustion of affine decoders with one optional product.
    spaces={frozenset({0}):()}
    for a in range(1,1<<n):
        for V,basis in list(spaces.items()):
            if a not in V:
                spaces.setdefault(V|{v^a for v in V},basis+(a,))
    return list(spaces.values())

def exhaustive():
    # b=2. Product of affine operands reduces mod linear functions to
    # the product of a basis for their span. Affine output shifts only relabel.
    V=planes(5)
    products=[v for v in V if len(v)==2]
    assert len(products)==155
    def opt(ops,width):
        v=[0]*(width+1)
        spaces=planes(width)
        for a,b in ops:
            c=[]
            for x in range(32):
                extra=((x&a).bit_count()&(x&b).bit_count()&1)<<5
                ok=(((x>>1)&(x>>3)&3).bit_count()^x)&1
                c.append((x|extra,ok))
            for basis in spaces:
                w=len(basis)
                if v[w]==16:
                    continue
                seen=[0]*(1<<w)
                for x,bad in c:
                    y=0
                    for u in basis:
                        y=2*y+((u&x).bit_count()&1)
                    seen[y]+=(-64 if bad else 1)
                v[w]=max(v[w],sum(x for x in seen if x>0))
        return len(spaces),v
    p,z=opt([(0,0)],5)
    q,o=opt(products,6)
    assert z==[0,0,0,4,8,16] and o==[0,0,8,16,16,16,16]
    return dict(linear=p,extended=q,products=len(products),z=z,o=o)

def walsh_shape(M,blocks=1,r=1,n=None):
    t=M//2+r//2+1
    pairs=M*(M-1)
    # Materialize each match, even if it requires a double NOT? Use one
    # complement of each bit overall, then references to its two polarities.
    a=blocks*(2*t*M*pairs+M*(M-2)+M-1)+blocks-1
    b=blocks*(2*M+3*t*M*pairs+3*(M-1))
    return sizes(n if n is not None else 2*M*blocks,a,b)

def walsh():
    rows=[]
    for line in (here/'walsh.log').read_text().splitlines():
        m,*h=map(int,line.split())
        s=m*2
        assert sum(h)==1<<s
        sign=[[((i//2)&j).bit_count()%2 for i in range(s)] for j in range(m)]
        def scores(x):
            return [s-2*sum(a^b for a,b in zip(x,y)) for y in sign]
        def check(x):
            v=sorted(scores(x))
            return v[-1]-v[-2]>2
        # Endpoint construction with u=1 for j=0 and k=1.
        mid=[sign[i%2][i] for i in range(s)]
        def towards(j):
            w=mid.copy()
            w[next(i for i in range(s) if mid[i]!=sign[j][i])]^=1
            return w
        x,y=towards(0),towards(1)
        samples=[sign[0],x,mid,y,sign[1]]
        assert list(map(check,samples))==[True,True,False,True,True]
        assert sum(a^b for a,b in zip(x,y))==2
        if m<=8:
            true=[0]*(m+1)
            for seed in it.product(range(2),repeat=s):
                vals=sorted(scores(seed))
                true[(vals[-1]-vals[-2])//4]+=1
            assert true==h
        z=walsh_shape(m)
        if m==16:
            B=Bank(s)
            neg=[B.gate(i) for i in range(s)]
            winners=[]
            t=m//2+1
            for j in range(m):
                clears=[]
                for k in range(m):
                    if k==j:
                        continue
                    T=[s+1]+[s]*t
                    for i in range(s):
                        if sign[j][i]!=sign[k][i]:
                            bit=i if sign[j][i] else neg[i]
                            T=[s+1]+[B.either(T[h0],B.gate(T[h0-1],bit)) for h0 in range(1,t+1)]
                    clears.append(T[-1])
                w=clears[0]
                for v in clears[1:]:
                    w=B.gate(w,v)
                winners.append(w)
            en=winners[0]
            for v in winners[1:]:
                en=B.either(en,v)
            measured=B.encode(en,[(x,check(x)) for x in samples],True)
            assert all(measured[k]==v for k,v in z.items())
            z=measured
        rows.append(dict(M=m,hist=h,live=sum(h[1:]),total=sum(h),legal=sum(h[1:])>=sum(h)//2,
                    words=[''.join(map(str,x)) for x in samples],scores=list(map(scores,samples)),cost=z))
    assert [q['legal'] for q in rows]==[False,False,True]
    return rows

def uniform():
    out=[]
    for e in range(20,101,4):
        n=1<<e
        D=(n+1).bit_length()
        b=max(1,max(i for i in range(1,D+1) if i**4*D*4<=n))
        M=1<<((n//(2*b)).bit_length()-1)
        s=2*M
        p=Fraction(8*(1+8*(16*b*M-1).bit_length()),s)
        tested=s>=8 and p<=1 and 4*p*p*s<=1 and 128*b*b*p*p*s*D<=1
        z=walsh_shape(M,b,1,n)
        out.append(dict(e=e,b=b,q=M.bit_length()-1,logCount=b*(M.bit_length()-1),
                        H=str(z['H']),L=str(z['L']),c=str(z['c']),p=[str(p.numerator),str(p.denominator)],tested=tested))
    return out

def data():
    family=[]
    for b in range(1,6):
        obj=gip(b,2)
        obj.update(cap=capacity(b,obj),dual=dual(b,obj))
        family.append(obj)
    e=exhaustive()
    print('PASS b=2 decoder subspaces',e['linear'],e['extended'],'products',e['products'],e['z'],e['o'])
    print('PASS budget cells',sum(len(c['cap']) for c in family),'and five exact primal/dual pairs')
    w=walsh()
    print('PASS Walsh counts',[(v['live'],v['total'],v['legal']) for v in w])
    print('M=16 circuit and CNF',w[-1]['cost'])
    scale=uniform()
    print('PASS sufficient tests for r=1 on grid exponents',[v['e'] for v in scale if v['tested']])
    return dict(family=family,extra=[gip(2,h) for h in [3,4]],exhaustive=e,walsh=w,scale=scale,
                syntax=syntax_data(),native=json.loads((here/'native/fixtures.json').read_bytes()))

def put(target,content):
    path=here/target
    if '--write' in sys.argv:
        path.write_bytes(content.encode())
    assert path.read_bytes()==content.encode()

if __name__=='__main__':
    out=json.dumps(data(),separators=(',',':'))
    put('atlas.json',out+'\n')
    if '--numbers' not in sys.argv:
        put('atlas.html',(here/'template.html').read_text().replace('@@DATA@@',out))
    print('PASS',len(out),'JSON characters')
