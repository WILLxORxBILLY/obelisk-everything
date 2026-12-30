"""The literal uniform construction and its scale audit. Never expand giant cases for the audit."""
import json,sys
from pathlib import Path
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from control import circuit,scan,counts,compile_bank
from syntax import parse

def mod(a,b):
    while a.bit_length()>=b.bit_length():a ^= b<<(a.bit_length()-b.bit_length())
    return a

def irreducible(d):
    for a in range(1<<d,2<<d):
        if all(mod(a,b) for b in range(2,2<<(d//2))):return a
    raise AssertionError()

def mul(a,b,P):
    c=0
    while b:
        if b&1:c^=a
        a<<=1
        b>>=1
    return mod(c,P)

def shifts(l,d,reps):
    P=irreducible(d)
    for a in range(1<<d):
        powers=[1]
        for _ in range(l-1):powers.append(mul(a,powers[-1],P))
        for b in range(1<<d):
            v=sum(((b&p).bit_count()%2)<<i for i,p in enumerate(powers))
            for _ in range(reps):yield v

def zeros(l,d):
    # Count field elements by exact degree. For each a the first l powers
    # span min(l,degree(a)) dimensions. Count b in their orthogonal space.
    exact={}
    for e in range(1,d+1):
        if d%e==0:
            exact[e]=(1<<e)-sum(v for i,v in exact.items() if e%i==0)
    return sum(v<<(d-min(l,e)) for e,v in exact.items())

def parameters(l,strong):
    assert l>=16
    r=1<<((l.bit_length()-1 if strong else l//4).bit_length()-1)
    d=(512*l*r*r-1).bit_length()
    return r,d,1+int(strong)

def source(l,strong):
    """Streaming the parameters is cheap. Materializing the actual syntax needs its full length."""
    r,d,reps=parameters(l,strong)
    B,e,_=circuit(1<<l,r,list(shifts(l,d,reps)))
    return B.encode(e,[])['raw']

def extract(raw,r,S,fixed=None):
    """Exact literal layout recognition given block size and shift schedule.
    All entries are checked against the disclosed source before using them.
    Caller provides a well-formed source and an explicit dictionary of raw fixings.
    """
    N,ops,out=parse(raw,False)
    n=N-1
    if not (0<r<=n<=len(raw) and n&(n-1)==0 and r&(r-1)==0
            and 0<len(S)<=len(raw) and all(0<=d<n for d in S)):
        return 'outside',None
    B,e,_=circuit(n,r,S)
    if B.ops!=ops or [e,N+1]!=out:return 'outside',None
    fixed={} if fixed is None else fixed
    for j in range(len(S)):
        R,gate,o=circuit(n,r,S,j)
        # One-hot prefix counters, parity and output flag. The cap includes
        # constants, partially processed orbits and gate macro intermediates.
        _,a=compile_bank(R,gate,[i for i in o if i not in fixed],64*len(S)*4**r,fixed)
        if a['hit'] is not None:
            assert scan(B,e,a['hit'])==1
            v=B.encode(e,[(tuple(map(int,a['hit'])),1)])
            assert v['raw']==raw
            return 'found',v['cases'][0]['model']
    return 'empty',None

def recognize(raw,strong,fixed=None):
    N,_,_=parse(raw,False)
    n=N-1
    if not ((1<<16)<=n<=len(raw) and n&(n-1)==0):return 'outside',None
    l=n.bit_length()-1
    r,d,reps=parameters(l,strong)
    if (reps<<(2*d))>len(raw):return 'outside',None
    return extract(raw,r,list(shifts(l,d,reps)),fixed)

def scale(l,strong):
    r,d,reps=parameters(l,strong)
    n=1<<l
    q=reps<<(2*d)
    u=(q-reps*zeros(l,d))*(n//2)
    t=n//(64*r*(q*q+4**r)) if strong else 0
    a=counts(n,r,q,u)
    return dict(l=l,d=d,strong=strong,t=str(t),**{k:str(x) for k,x in a.items()})

def audit():
    tests=0
    for d in range(1,6):
        for l in range(1,9):
            v=list(shifts(l,d,2))
            assert v.count(0)==2*zeros(l,d)
            assert all(a==b for a,b in zip(v[::2],v[1::2]))
            for i in range(1,1<<l):
                assert abs(sum((-1)**((x&i).bit_count()) for x in v))*(1<<d)<=len(v)*(l-1)
                tests+=1
    print('finite field lists and nonempty characters',tests)
    x=json.loads((root/'control.json').read_text())['small']
    raw=x['source']['raw']
    ok,v=extract(raw,4,x['S'],{0:1,1:1})
    assert ok=='found' and v[:3]=='111'
    assert extract(raw,4,x['S'],dict(enumerate([0]*8+[1])))[0]=='empty'
    assert extract(raw,4,x['S'][::-1])[0]=='outside'
    print('literal layout and raw restrictions verified. Wrong schedule rejected.')
    out=[scale(l,s) for l in [16,32,64,96,128,192,256] for s in [False,True]]
    print('symbolic scales',len(out),'last H',out[-1]['H'],'t',out[-1]['t'])
    return out
if __name__=='__main__':
    p=root/'family.json'
    data=json.dumps(audit(),indent=2)+'\n'
    if '--write' in sys.argv:p.write_text(data)
    assert p.read_text()==data
    print('PASS')
