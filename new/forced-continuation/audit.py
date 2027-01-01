"""Independent finite checks with low-bit pivots and scalar evaluation."""
import sys,json,hashlib,itertools,operator,functools,re,subprocess,struct
from pathlib import Path
if not __debug__:raise RuntimeError('enable assertions')
out=Path(sys.argv[1])
s=subprocess.check_output(['git','show','5a8f616930531aa8a045c90148ec1ff682c5fbce:new/blueprint-derive/native/DeriveControl.obl'],text=True)
raw={name:json.loads(row) for name,row in re.findall(r'^read ([ra]\d+) = (\[.*\])$',s,re.M)}
def pack(row):return int(''.join(map(str,row))[::-1],2)
def vals(letter,n):return map(pack,zip(*(raw[letter+str(i)] for i in range(n))))
cases=dict(zip(vals('r',10),vals('a',47)))
keys=sorted(cases)
assert len(keys)==231
rows=[1+2*x+2048*((x>>9)&((x>>1)^(x>>8))&1) for x in keys]
V=[pack(x>>i&1 for x in rows) for i in range(12)]
T=[pack(cases[x]>>i&1 for x in keys) for i in range(47)]
def read(n):return json.loads((out/(n+'.json')).read_text())
def rank(seq):
    d={}
    for x in seq:
        while x and (x&-x) in d:x^=d[x&-x]
        if x:d[x&-x]=x
    return len(d)
def mono(A,n):
    return [functools.reduce(operator.and_,p) for p in itertools.combinations_with_replacement(A,n)]
dual={int(i):int(w,16) for i,w in read('dual').items()}
assert len(dual)==45 and rank(V+T)==57 and rank(V)==12
M=mono(V,3)
for i,w in dual.items():
    assert 0<w<1<<231 and not any((w&x).bit_count()%2 for x in M)
    assert all((w&T[j]).bit_count()%2==(i==j) for j in dual)
assert rank(M)==137 and rank(M+T)==182
S=read('report')
assert S['classes']=={'0':[8192,4096],'15':[32768,0]}
def lin(m):return pack((m&x).bit_count()&1 for x in rows)
G=[]
for a,b,c,d,m,alpha,e,gamma,v in S['examples']:
    for x,r in zip(keys,rows):
        f=lambda k:(r&k).bit_count()&1
        g=f(2*a)&f(2*b)
        y=(g^f(c))&f(2*d)
        z=(y^f(m)^(g&alpha))&f(e)
        assert z^f(v)^(gamma&g)==cases[x]&1
    g=lin(2*a)&lin(2*b); y=(g^lin(c))&lin(2*d)
    G.extend([g,y])
assert rank(V+T+G)==61
for src in out.glob('*.obl'):
    r=read(src.stem+'.receipt')
    assert not r['exit'] and all(k[-1] for k in r['checks']) and hashlib.sha256(src.read_bytes()).hexdigest()==r['source']
print('45 dual trades, two disjoint witnesses over 231 keys and native receipts checked')
if len(sys.argv)>2:
    tmp=Path(sys.argv[2])
    n=0
    with (tmp/'prefixes.txt').open() as f:
        for i,line in enumerate(f):
            if i%3581:continue
            j,a,b,d,e,t,u,w=map(int,line.split())
            g=lin(a*2)&lin(b*2);c=lin(u&4095);m=lin((u>>12)&4095)
            if w and not t:m^=g^c
            y=(g^c)&lin(2*(d^(e if w else 0)))
            z=(y^m^(g if u>>25 else 0))&lin(e*2+t)
            assert rank(V+[z^T[j]^(g if u>>24&1 else 0)])==12
            A=V+[g,y,T[j]]
            B=mono(A,2)
            assert rank(A)==15 and rank(A+T)==59 and rank(B+T)-rank(B)==44
            n+=1
    assert i+1==3717120
    print(n,'sampled prefix ranks checked independently')
