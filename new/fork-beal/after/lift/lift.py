"""Deterministic compiler for printed AND/NOT markers. See LIFT.md."""
from pathlib import Path
import sys,collections,hashlib,json
from fractions import Fraction as F
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'packets'))
from forest import Nodes
from quadratic import Extract, Bank, ZERO, ONE, menu, signed, source, evaluate

def machine(k,roots,W):
    layer=[tuple(roots)]
    edges=[]
    for i in range(k.n):
        dest={}
        step=[]
        for z in layer:
            pair=[]
            for b in (0,1):
                q=tuple(k.fix(u,i,b) for u in z)
                pair.append(dest.setdefault(q,len(dest)))
                if len(dest)>W:return None
            step.append(pair)
        layer=list(dest)
        edges.append(step)
    assert all(v in (0,1) for z in layer for v in z)
    return dict(edges=edges,out=layer,width=max([len(layer)]+list(map(len,edges))))

def equations(k,top):
    seen=set()
    todo=[(top,1)]
    rows=[]
    while todo:
        u,val=todo.pop()
        if (u,val) in seen:continue
        seen.add((u,val))
        op,*args=k.nodes[u]
        if op=='and' and val:todo.extend((i,1) for i in args)
        elif op=='neg':todo.append((args[0],1-val))
        else:
            q=ONE if val else ZERO
            atoms=set()
            active={u}
            while active:
                j=max(active)
                active.remove(j)
                gate,*a=k.nodes[j]
                if k.ps[j] is not None:q^=k.ps[j]
                elif gate=='neg':
                    q^=ONE
                    active.symmetric_difference_update(a)
                elif gate=='xor':active.symmetric_difference_update(a)
                else:atoms.add(j)
            if atoms or q:rows.append((q,frozenset(atoms)))
    return sorted(rows,key=lambda r:len(r[0])+len(r[1]))

def eliminate(rows,retained):
    pivot={}
    out=[]
    for i,(q,t) in enumerate(rows):
        proof=1<<i
        while t-retained:
            a=max(t-retained)
            if a not in pivot:
                pivot[a]=(q,t,proof)
                break
            v,w,p=pivot[a]
            q,t,proof=q^v,t^w,proof^p
        else:
            if q or t:out.append((q,t,proof))
    for q,t,proof in out:
        a,b=ZERO,frozenset()
        for i,(c,d) in enumerate(rows):
            if proof>>i&1:a,b=a^c,b^d
        assert (a,b)==(q,t) and t<=retained
    return out,len(pivot)

def split_poly(q,n):
    edges=[0]*n
    bit=[0]*n
    for m in q:
        if m==0:continue
        i=(m&-m).bit_length()-1
        if m.bit_count()==1:bit[i]=1
        else:
            assert m.bit_count()==2
            edges[i]|=m^(1<<i)
    return edges,bit,int(0 in q)

def rank(rows):
    b={}
    for z in rows:
        while z and z.bit_length() in b:z^=b[z.bit_length()]
        if z:b[z.bit_length()]=z
    return len(b)

def cuts(edges):
    n=len(edges)
    return [max((rank(x>>k for x in edges[d:k]) for k in range(d+1,n)),default=0) for d in range(n+1)]

def sum_sign(phase,v,stream,signs):
    edges,linear,c=phase
    n=len(edges)
    z=p=0
    for i,b in enumerate(map(int,v)):
        if b:
            c^=linear[i]^(p>>i&1)
            p^=edges[i]
        z=stream['edges'][i][z][b]
    counts={(z,p>>len(v)):(-1)**c}
    high=1
    for i in range(len(v),n):
        nxt=collections.defaultdict(int)
        for (z,p),a in counts.items():
            u,w=stream['edges'][i][z]
            nxt[u,p>>1]+=a
            nxt[w,(p>>1)^(edges[i]>>(i+1))]+=a*(-1)**(linear[i]^(p&1))
        counts=nxt
        high=max(high,len(counts))
    return sum(signs[z]*x for (z,p),x in counts.items()),high

class Compiler:
    def __init__(self,raw,W,tau,d=None):
        assert W>=1 and tau>=1
        sys.setrecursionlimit(max(sys.getrecursionlimit(),3*len(raw)))
        src=self.source=Extract(raw,False)
        n=self.n=src.n
        self.scale=1<<tau
        k=Nodes(n)
        top=k.build(src.code,src.w)
        rows=equations(k,top)
        kept=[]
        stream=machine(k,[],W)
        for a in sorted(set().union(*(t for _,t in rows))):
            trial=machine(k,kept+[a],W)
            if trial:
                stream=trial
                kept.append(a)
        self.stream=stream
        obs,self.opaque=eliminate(rows,set(kept))
        self.eqs=obs
        if d is None:
            d=1
            while max(0,(len(obs)-1)//d)*self.scale>=1<<d:d+=1
        self.q=1<<d
        self.order=max(0,(len(obs)-1)//d)
        if self.order>=self.q:raise ValueError('field too small')
        weights=menu([frozenset([i]) for i in range(len(obs))],d)
        self.terms=[]
        perphase={}
        for mask,m in sorted(weights.items(),key=lambda a:sorted(a[0])):
            q,t=ZERO,frozenset()
            for j in mask:q,t=q^obs[j][0],t^obs[j][1]
            signs=[(-1)**sum(row[j] for j,a in enumerate(kept) if a in t) for row in stream['out']]
            phase=split_poly(q,n)
            if not t:r=[0]*(n+1)
            else:
                if q not in perphase:perphase[q]=cuts(phase[0])
                r=perphase[q]
            self.terms.append((m,q,phase,signs,r,bool(t)))
        def tok(q,t):return dict(monomials=sorted(map(str,q)),atoms=sorted(t))
        self.proof=dict(n=n,W=W,tau=tau,d=d,sha=hashlib.sha256(raw.encode()).hexdigest(),
          original=[tok(q,t) for q,t in rows],kept=kept,stream=stream,pivots=self.opaque,
          consequences=[dict(**tok(q,t),fromRows=[i for i in range(len(rows)) if p>>i&1]) for q,t,p in obs],
          menu=[dict(mult=m,signs=s,quadratic=sorted(map(str,q)),cutRanks=r,mixed=b)
                for m,q,_,s,r,b in self.terms])
        self.maxstates=0
    def bounds(self,v):
        assert len(v)<=self.n
        lo=hi=0
        M=1<<(self.n-len(v))
        for m,q,phase,signs,r,mixed in self.terms:
            if mixed and (1<<r[len(v)])>=self.stream['width']*self.scale**2:
                lo-=m*M
                hi+=m*M
                continue
            if not mixed:y=signed(q,self.n,v)
            else:
                y,t=sum_sign(phase,v,self.stream,signs)
                self.maxstates=max(t,self.maxstates)
                assert t<=(self.stream['width']*self.scale)**2
            lo+=m*y*self.scale
            hi+=m*y*self.scale
        den=self.q**2*self.scale
        return F(lo,den),F(hi,den)
    def cap(self,v):
        return min(1<<(self.n-len(v)),int(self.bounds(v)[1]))
    def lower(self,v):
        if self.opaque:return 0
        L=self.bounds(v)[0]-F(self.order*(1<<(self.n-len(v))),self.q)
        return max(0,-(-L.numerator//L.denominator))


def plant(r,h,opaque=True):
    assert h>=2*r+4 and r>=2
    B=Bank(h)
    g=B.gate
    p=h
    for i in range(r):p=B.xor(p,g(i,r+i))
    # Nonlinear suffix observation. Requires width two.
    stream=0
    for i in range(1,r):stream=B.either(stream,i)
    if opaque:
        tail=h
        for i in range(2*r+3,h):tail=B.either(tail,i)
        # Leave this cross-cut dependence opaque. No table for its values.
        mystery=g(B.either(tail,p),B.either(tail,B.xor(p,r)))
    else:mystery=h
    en=g(mystery)
    for i in range(3):
        u=B.xor(p,2*r+i)
        en=g(en,g(B.xor(mystery,B.xor(stream,u))))
    return B,en

def walk(C):
    h=C.n
    v=''
    path=[]
    while len(v)<h:
        m=1<<(h-len(v))
        lo,hi=C.bounds(v)
        a,b=C.cap(v+'0'),C.cap(v+'1')
        assert a+b<=C.cap(v)<m
        path.append(dict(v=v,M=str(m),U=str(C.cap(v)),zero=str(a),one=str(b),
                         lo=str(lo),hi=str(hi)))
        v+='0' if a<m//2 else '1'
    assert C.cap(v)==0 and not C.source.true(v)
    return dict(seed=v,steps=path)


def family(n,k,r):
    h=2*((n-k-2)//2)
    B,en=plant(r,h)
    payload=source(B,en,n-h)
    u=B.gate(en)
    raw=B.encode(u,[])['raw']
    pair=[B.encode(B.gate(u),[])['raw'],raw]
    B.ops.pop()
    tests=[Compiler(t,4,3,3) for t in pair]
    upper=[C.cap('') for C in tests]
    M=1<<h
    lower=[max(C.lower(''),M-upper[1-i]) for i,C in enumerate(tests)]
    J=[i for i in range(2) if lower[i]<(1<<k)]
    assert J==[0] and sum(upper[i] for i in J)<=M//4
    C=tests[J[0]]
    path=walk(C)
    # Audit only. Mystery = tailNZ OR (p AND (p xor y_0)).
    count=(1<<(2*r))-((1<<(r-1))-1)*(1<<(r-1))
    assert count<1<<k
    N,ops,(on,w)=__import__('quadratic').parse(payload['raw'],False)
    examples=[]
    for x in (path['seed'],'0'*h):
        tails=[x+s*(n-h) for s in '01']
        vals=[evaluate(n,ops,w,t) for t in tails]
        assert all(evaluate(n,ops,on,t) for t in tails)
        assert int(vals[0]==vals[1])==evaluate(h,B.ops,u,x)
        examples.append((list(map(int,x)),int(vals[0]==vals[1])))
    tagged=B.encode(u,examples)
    assert tagged['raw']==raw
    assert C.opaque==1 and len(C.eqs)==3 and all(t for q,t,p in C.eqs)
    kept=set(C.proof['kept'])
    assert all(set(z['atoms'])-kept for z in C.proof['original'])
    assert max(max(t[4]) for t in C.terms)==r
    def short(z):
        return {key:value for key,value in z.items() if key in ['V','H','A','T','L','c','N']}
    cuts=next(z for z in C.proof['menu'] if z['mixed'])['cutRanks']
    scan=dict(ranks=cuts,threshold=(C.stream['width']*C.scale**2-1).bit_length(),
                states=C.maxstates,stream=[len(z) for z in C.stream['edges']]+[len(C.stream['out'])])
    result=dict(h=h,k=k,n=n,r=r,marked=str(count),budget=str(M//4),scan=scan,
        path=path,G1=short(payload),tagged=short(tagged),g=raw,marker=pair[0],proof=C.proof,
        J=J,upper=list(map(str,upper)),lower=list(map(str,lower)),reply=examples[0][1])
    if h==52:result.update(cnf=tagged['cnf'],cases=tagged['cases'],source=payload['raw'])
    print('G1',n,h,r,payload['H'],'bits',tagged['L'],'CNF bits',count,'leaks',C.maxstates,'states',upper[0],'slots',J)
    return result


def sharp():
    rows=[]
    for r in range(2,10):
        for k in range(r%2,r+1,2):
            # state stores first k x-bits; pair untouched coordinates on each side
            total=0
            B=lambda x:sum((x>>j&1)*(x>>(j+1)&1) for j in range(k,r,2))
            for x in range(1<<r):
                for y in range(1<<r):
                    p=(x&y).bit_count()+B(x)+B(y)
                    stream=(x&y&((1<<k)-1)).bit_count()
                    total+=(-1)**((p+stream)%2)
            assert total==1<<(2*r-(r-k)//2)
            rows.append(dict(r=r,W=1<<k,bias=str(F(total,1<<(2*r)))))
    return rows

def audit():
    logs=[]
    for opacity in (False,True):
        B,en=plant(4,12,opacity)
        raw=B.encode(en,[])['raw']
        C=Compiler(raw,2,1,3)
        def test(v):
            M=1<<(12-len(v))
            if len(v)==12:
                actual=evaluate(12,B.ops,en,v)
                x=int(v[::-1],2)
                ideal=int(all(((x>>8>>i)&1)==(((x&(x>>4)&15).bit_count()%2)^int(bool(x&15))) for i in range(3)))
                coverage=C.cap(v)
                assert actual<=coverage and coverage==ideal
            else:
                a,b=test(v+'0'),test(v+'1')
                actual=a[0]+b[0]
                coverage=a[1]+b[1]
                assert a[2]+b[2]<=C.cap(v)
            lo,hi=C.bounds(v)
            assert lo<=coverage<=hi and C.lower(v)<=actual<=coverage<=C.cap(v)<=M
            return actual,coverage,C.cap(v)
        count=test('')
        assert C.opaque==int(opacity) and C.stream['width']==2
        logs.append(dict(opaque=opacity,counts=count,states=C.maxstates,prefixes=8191))
    # An unauthenticated change to a projected stream cannot be accepted.
    # The transcript is public. Recompile before replay, never trust supplied states.
    return logs


def check_certificate(z):
    import copy
    C=Compiler(z['marker'],4,3,3)
    reference=json.loads(json.dumps(C.proof))
    def valid(p):return p==reference
    assert valid(json.loads(json.dumps(z['proof'])))
    for kind in range(4):
        p=copy.deepcopy(reference)
        if kind==0:p['stream']['edges'][0][0].reverse()
        if kind==1:p['consequences'][0]['fromRows'].pop()
        if kind==2:next(x for x in p['menu'] if x['mixed'])['cutRanks'][0]=0
        if kind==3:p['menu'].pop()
        assert not valid(p)
    print('PASS four rejected certificate mutations',z['n'])
    return len(json.dumps(reference,sort_keys=True,separators=(',',':')).encode())

if __name__=='__main__':
    controls=audit()
    print('PASS',controls)
    cases=[family(81,27,12),family(256,64,25)]
    for z in cases:z['certBytes']=check_certificate(z)
    data=dict(controls=controls,sharp=sharp(),cases=cases)
    path=root/'lift.json'
    s=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(s)
    assert s==path.read_text()
    print('PASS all rank equalities and replay',len(s),'bytes')
