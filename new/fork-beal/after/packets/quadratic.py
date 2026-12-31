"""Quadratic constraints from actual XOR/AND/NOT syntax. No counts from truth tables feed the algorithm."""
import collections, functools, itertools, json, math, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT.parent / 'replace'))
from examples import Bank, parse

# Boolean ANF. Each monomial is a set of indices encoded as a bitmask.
ZERO = frozenset()
ONE = frozenset([0])
def X(i):
    return frozenset([1 << i])

def mul(a,b):
    c=set()
    for i in a:
        for j in b:
            c.symmetric_difference_update([i|j])
    if any(v.bit_count()>2 for v in c):
        return None
    return frozenset(c)

def signed(p,n,v):
    """Sum (-1)^p over extensions of prefix v by eliminating quadratic pairs."""
    lower=(1 << len(v))-1
    yes=sum((int(x)<<i) for i,x in enumerate(v))
    c=set()
    for m in p:
        if m & (lower ^ yes) == 0:
            c.symmetric_difference_update([m ^ (m&lower)])
    k=n-len(v)
    while True:
        edge=next((z for z in c if z.bit_count()==2),None)
        if edge is None:
            if any(c): return 0
            return -(1<<k) if c else 1<<k
        x=edge & -edge
        y=edge ^ x
        c.remove(edge)
        a={z^x for z in c if z&x}
        b={z^y for z in c if z&y}
        c={z for z in c if z&edge==0} ^ set(mul(a,b))
        k-=1 # Two variables removed, factor two pulled out.

# Public binary polynomial arithmetic, used only for a small deterministic averaging menu.
def rem(a,b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

@functools.lru_cache(None)
def modulus(d):
    return next(u for u in range(1 << d,2 << d)
                if all(rem(u,v) for v in range(2, 2 << (d//2))))

def product(a,b,mod):
    x=0
    while b:
        if b & 1: x ^= a
        a<<=1
        b>>=1
    return rem(x,mod)

def menu(eqs,d):
    """Collect identical signs with multiplicities. Q^2 ordered masks before grouping."""
    Q=1<<d
    mod=modulus(d)
    tally=collections.Counter()
    for alpha in range(Q):
        ps=[ZERO]*d
        weight=1
        for i,p in enumerate(eqs):
            a=product(1<<(i%d),weight,mod)
            if i%d==d-1:
                weight=product(weight,alpha,mod)
            for j in range(d):
                if a>>j&1: ps[j] ^= p
        # Associate each dot product beta with a character.
        chars=[ZERO]
        for p in ps:
            chars.extend([t ^ p for t in chars])
        tally.update(chars)
    assert sum(tally.values())==Q*Q
    return tally

def evaluate(n,ops,wire,bits):
    vals=[*map(int,bits),0,1]
    for t in ops:
        vals.append((1-vals[t[0]]) if len(t)==1 else vals[t[0]]&vals[t[1]])
    return vals[wire]

class Extract:
    """Unroll exact demanded conjunctions. Return necessary equations even on partial parses."""
    def __init__(self,raw,transform=True,demand=None):
        n,ops,(w,_)=parse(raw,False)
        self.n=n
        self.ops=ops
        self.w=w
        # Bank.xor is AND(NOT(AND(i,j)),NOT(AND(NOT(i),NOT(j)))).
        code=[('raw',i) for i in range(n)]+[('0',),('1',)]
        high=list(range(n))+[-1,-1]
        shears={}
        for op in ops:
            z=('neg' if len(op)==1 else 'and',*op)
            if len(op)==2:
                a,b=(code[j] for j in op)
                if a[0]==b[0]=='neg':
                    c,d=code[a[1]],code[b[1]]
                    if c[0]==d[0]=='and' and all(code[v]==('neg',u) for u,v in zip(c[1:],d[1:])):
                        z=('xor',*c[1:])
                        if transform:
                            for i,j in (c[1:],c[:0:-1]):
                                if i<n and high[j]<i:
                                    shears[i]=(len(code),j)
            high.append(max(high[k] for k in op))
            code.append(z)
        self.shears=shears
        basis={p[0]:X(i) for i,p in shears.items()}
        anf=[]
        for j,(op,*args) in enumerate(code):
            if j in basis: z=basis[j]
            elif op=='raw': z=X(j) if j not in shears else None
            elif op in ('0','1'): z=ZERO if op=='0' else ONE
            elif any(anf[x] is None for x in args): z=None
            else:
                x=anf[args[0]]
                if op=='neg': z=x^ONE
                elif op=='xor': z=x^anf[args[1]]
                else: z=mul(x,anf[args[1]])
            anf.append(z)
        self.code=code
        todo=[(w,1)] if demand is None else [demand]
        seen=set()
        opaque=[]
        eqs=[]
        while todo:
            j,b=todo.pop()
            if (j,b) in seen: continue
            seen.add((j,b))
            op,*args=code[j]
            if op=='and' and b:
                todo.extend((i,b) for i in args)
            elif op=='neg': todo.append((args[0],1-b))
            elif anf[j] is None: opaque.append((j,b))
            else: eqs.append(anf[j]^(ONE if b else ZERO))
        self.opaque=opaque
        self.eqs=eqs

    def forward(self,v):
        out=list(v)
        for i,(w,_) in self.shears.items():
            if i<len(v):
                out[i]=str(evaluate(self.n,self.ops,w,v+'0'*(self.n-len(v))))
        return ''.join(out)

    def true(self,v):
        assert len(v)==self.n
        return evaluate(self.n,self.ops,self.w,v)

class Slots:
    def __init__(self,decoder,d):
        self.p=decoder
        self.d=d
        self.Q=1<<d
        self.order=max(0,(len(decoder.eqs)-1)//d)
        assert self.order<self.Q
        self.ps=menu(decoder.eqs,d)

    def numerator(self,v):
        p=self.p
        u=p.forward(v)
        value=sum(m*signed(q,p.n,u) for q,m in self.ps.items())
        assert value>=0 and value%self.Q==0
        return value//self.Q

    def cap(self,v):
        return self.numerator(v)//self.Q

    def choose(self):
        """Descend to a free point with slack, then verify on the full predicate."""
        p=self.p
        path=[]
        v=''
        while len(v)<p.n:
            count=1<<(p.n-len(v))
            root=self.cap(v)
            if root==count: return None
            a=self.cap(v+'0')
            b=self.cap(v+'1')
            assert a+b<=root
            path.append(dict(prefix=v,U=root,left=a,right=b,m=count))
            v+='0' if a<count//2 else '1'
        assert self.cap(v)==0 and not p.true(v)
        return dict(seed=v,steps=path)

def planted(h,cut,opaque=False):
    """One anchor per nonfree bit. The last bit has a nonlinear triangular mask."""
    b=Bank(h)
    g=b.gate
    r=h-1
    mask=0
    for j in range(1,cut): mask=g(mask,j)
    last=b.xor(r,mask)
    done=h+1
    for i in range(cut,h):
        z=last if i==r else g(g(i))
        for j in range(i//2):
            z=b.xor(z,g(j,i-1-j))
        done=g(done,g(z))
    if opaque: done=g(done,g(mask))
    return b,done

def source(b,en,d):
    """Literal G1 binary no-blank source, constant enable and variable payload."""
    h=b.n
    u=Bank(h+d)
    for row in b.ops:
        u.gate(*(i+d if i>=h else i for i in row))
    z=u.n+1
    for j in range(h,h+d): z=u.gate(z,u.gate(j))
    color=u.gate(en+d,z)
    encoded=u.encode(color,[])
    r=(encoded['V']-2).bit_length()
    raw=encoded['raw'][:-2*r]+f'{u.n+1:0{r}b}'+f'{color:0{r}b}'
    assert parse(raw,False)==(h+d,u.ops,[u.n+1,color])
    return dict(N=h+d,A=encoded['A'],T=encoded['T'],H=len(raw),raw=raw)

def classify_binary(raw,d,q,k):
    """Printed reply is NOT(enable(raw)). Inspect both labels. No predominant colour input."""
    p=Extract(raw)
    clauses=[]
    todo=[p.w]
    seen=set()
    while todo:
        j=todo.pop()
        if j in seen: continue
        seen.add(j)
        op,*args=p.code[j]
        if op=='and': todo.extend(args)
        else: clauses.append(j)
    # A failed conjunction is witnessed by any one failed conjunct.
    terms=[[p],[Extract(raw,demand=(j,0)) for j in clauses]]
    slots=[]
    M=1<<p.n
    for i,label in enumerate(terms):
        lower=upper=0
        tickets=[]
        for t in label:
            sc=Slots(t,d)
            load=sc.numerator('')
            upper+=load//sc.Q
            if not t.opaque:
                lower=max(lower,(load-sc.order*M)//sc.Q)
            tickets.append(dict(wt=load,e=sc.order,opaque=len(t.opaque)))
        slots.append(dict(label=i,lower=lower,upper=min(M,upper),terms=tickets,
                          mark=lower<(1<<k)))
    if sum(z['upper'] for z in slots if z['mark'])>M//q:
        return None
    return slots

def family(h,cut,d):
    b,en=planted(h,cut)
    raw=b.encode(en,[])['raw']
    p=Extract(raw)
    identity=Extract(raw,False)
    assert not p.opaque and identity.opaque and set(p.shears)=={h-1}
    s=Slots(p,d)
    slot=s.cap('')
    assert slot<=1<<(h-2)
    path=s.choose()
    assert path is not None
    # Use independently constructed fixtures only after producing the result.
    def model(t):
        x=list(map(int,t))
        for i in range(cut,h):
            x.append(sum(x[j]*x[i-1-j] for j in range(i//2))%2)
        x[-1]^=int(all(x[:cut]))
        return ''.join(map(str,x))
    hits=[model(t) for t in itertools.product('01',repeat=cut)]
    assert len(set(hits))==1<<cut and all(p.true(t) for t in hits)
    tests=[(list(map(int,t)),int(t in hits)) for t in [*hits,path['seed']]]
    encoded=b.encode(en,tests)
    assert encoded['raw']==raw
    useful=dict(h=h,cut=cut,Q=s.Q,order=s.order,characters=len(s.ps),slot=slot,
                budget=1<<(h-2),equations=len(p.eqs),missedWithoutShear=len(identity.opaque),
                masks=[[i,w,j] for i,(w,j) in p.shears.items()],path=path,examples=hits,encoding=encoded)
    assert s.Q*len(hits)<=s.numerator('')<=len(hits)*s.Q+((1<<h)-len(hits))*s.order
    if h==8:
        audit=[]
        for i in range(h+1):
            for t in itertools.product('01',repeat=i):
                v=''.join(t)
                m=1<<(h-i)
                count=sum(r.startswith(v) for r in hits)
                a=s.numerator(v)
                cap=a//s.Q
                assert count*s.Q<=a<=count*s.Q+(m-count)*s.order
                if i<h:
                    assert a==s.numerator(v+'0')+s.numerator(v+'1')
                    assert cap>=s.cap(v+'0')+s.cap(v+'1')
                else: assert count==cap==p.true(v)
                audit.append(dict(prefix=v,U=cap,load=a,true=count,m=m))
        useful.update(tree=audit)
    if h==18:
        g1=source(b,en,7)
        n,ops,(on,w)=parse(g1['raw'],False)
        assert math.isqrt(n)==5 and h==2*((n-math.isqrt(n)-2)//2) and len(hits)<1<<5
        for t in [*hits,path['seed']]:
            assert evaluate(n,ops,on,t+'0'*7)==1
            assert evaluate(n,ops,w,t+'0'*7)==p.true(t)
            assert evaluate(n,ops,w,t+'1'*7)==0
        useful['G1']=g1
        classes=classify_binary(raw,d,4,5)
        assert classes and [a['mark'] for a in classes]==[True,False]
        assert classes[0]['upper']==slot and classes[1]['lower']<=((1<<h)-len(hits))
        useful['classes']=classes
        print('PASS normalized binary classes (lower,upper,mark)',[(c['lower'],c['upper'],c['mark']) for c in classes])
    print('PASS bits',h,'equations',len(p.eqs),'Q',s.Q,'characters',len(s.ps),'marks',len(hits),'slots',slot,'/',1<<(h-2),'free',path['seed'])
    return useful

def pair_audit():
    count=0
    for n in range(5):
        monos=[v for v in range(1<<n) if v.bit_count()<=2]
        for ones in itertools.product(range(2),repeat=len(monos)):
            p=frozenset(i for i,j in zip(monos,ones) if j)
            def descend(v,x):
                nonlocal count
                if len(v)==n:
                    total=(-1)**sum(int(z&x==z) for z in p)
                else: total=descend(v+'0',x)+descend(v+'1',x|1<<len(v))
                assert total==signed(p,n,v)
                count+=1
                return total
            descend('',0)
    return count

def controls():
    # Partial parses retain only necessary equations and may produce spurious marks.
    b,w=planted(8,3,True)
    p=Extract(b.encode(w,[])['raw'])
    assert p.opaque
    s=Slots(p,4)
    assert s.cap('')<=64 and s.choose()
    falseHits=0
    for j in range(256):
        t=f'{j:08b}'
        assert s.cap(t)>=p.true(t)
        falseHits+=s.cap(t)-p.true(t)
    assert falseHits==1
    # Adversarial high-degree singleton complement with no supported syntax leaves no usable slots.
    t=Bank(8)
    y=0
    for j in range(1,8): y=t.gate(y,j)
    p2=Extract(t.encode(t.gate(y),[])['raw'])
    assert p2.opaque and Slots(p2,2).choose() is None
    # Violating Q > order: nonzero binary field polynomial X^2+X kills both field elements.
    bad=menu([ZERO,ONE,ONE],1)
    assert bad==collections.Counter({ZERO:4})
    return dict(extra=falseHits,root=s.cap(''),fallback='unresolved',undersized=4)

def graph(r):
    n=2*r+1
    b=Bank(n)
    mask=0
    for j in range(1,r): mask=b.gate(mask,j)
    z=b.xor(n-1,mask)
    for j in range(r): z=b.xor(z,b.gate(j,r+j))
    f=b.encode(b.gate(z),[])
    p=Extract(f['raw'])
    assert not p.opaque and len(p.eqs)==1
    s=Slots(p,1)
    assert s.cap('')==1<<(n-1)
    return dict(r=r,rank=2*r,degree=r,H=f['H'],L=f['L'],A=f['A'],T=f['T'],
                resolved=str(s.cap('')),peakFloor=(4**((r-1)//2)+4*3**((r-1)//2)-1)//(4*3**((r-1)//2)))

def barrier():
    # Check all 2^(2^4-1) triangular tree automorphisms, not just translations.
    n=4
    monos=[i for i in range(1<<n) if i.bit_count()<=2]
    def row(x):
        return sum(1<<i for i,a in enumerate(monos) if x&a==a)
    table=list(map(row,range(1<<n)))
    swaps=1<<((1<<n)-1)
    for choice in range(swaps):
        piv={}
        for x in monos:
            y=x
            for j in range(n):
                idx=(1<<j)-1+(x% (1<<j))
                y ^= ((choice>>idx)&1)<<j
            z=table[y]
            while z and z.bit_length() in piv: z ^= piv[z.bit_length()]
            assert z
            piv[z.bit_length()]=z
    return dict(bits=n,ball=len(monos),rank=len(monos),permutations=swaps)

if __name__=='__main__':
    checks=pair_audit()
    ctl=controls()
    print('PASS Gaussian prefix checks',checks,'partial parse and negative controls',ctl)
    sets=[family(8,3,4),family(18,4,5)]
    graphs=[graph(r) for r in (4,8,16,32,64,128)]
    print('PASS high-degree graph (r, H, L, peak floor)',[(g['r'],g['H'],g['L'],g['peakFloor']) for g in graphs])
    ball=barrier()
    print('PASS triangular obstruction',ball)
    out=dict(trees=sets,graphs=graphs,barrier=ball,controls=ctl,gaussian=checks)
    data=json.dumps(out,separators=(',',':'))+'\n'
    file=ROOT/'quadratic.json'
    if '--write' in sys.argv: file.write_text(data)
    assert file.read_text()==data
    print('PASS quadratic.json',len(data),'bytes')
