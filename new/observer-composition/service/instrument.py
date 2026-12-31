"""Direct single-turn implementation of a local payload + receipt update.
No language-internal numeric decomposition or conditional branch. Fixed native
body, installation varies. The actual endpoint binding remains a premise.
"""
from itertools import combinations,product
from functools import cache
from pathlib import Path
from collections import Counter
import sys,os,json,subprocess,tempfile,hashlib
def p(x):return x.bit_count()%2
def mul(x,y):
    z=0
    for i in range(6):
        if y>>i&1:z^=x<<i
    for i in range(10,5,-1):
        if z>>i&1:z^=67<<(i-6)
    return z
@cache
def trace(x):
    z=0
    for j in range(6):z^=x;x=mul(x,x)
    assert z in (0,1)
    return z
def Q(a):return p(a&(a>>4)&15)
def B(a,b):return p(((a>>4&b)^(b>>4&a))&15)
def turn(a,z):return z^(B(a,z)*a)
def receipt(i,a):return (a>>4)|(mul(i,a>>4)<<4)
def rank(rows):
    basis={}
    for x in rows:
        while x:
            j=x.bit_length()
            if j not in basis:basis[j]=x;break
            x^=basis[j]
    return len(basis)
V=range(256);S=range(1,64);actors=[a for a in V if Q(a)]
A=[1<<j for j in range(8)]
def wedge(u,v):
    return sum(((((u>>i)&(v>>j))^((v>>i)&(u>>j)))&1)<<k for k,(i,j) in enumerate(combinations(range(10),2)))

def sq(d,t):
    if d==20:return trace(mul((t>>8)&63,(t>>14)&63))
    if d==22:return sq(20,t)^((t>>20)&(t>>21)&1)
    assert d==28
    return p((t>>8)&(t>>18)&1023)
def chi(d,a,b):return Q(a)^Q(b)^Q(a^b)^sq(d,a)^sq(d,b)^sq(d,a^b)
def live(d,i,a):
    y=a>>4
    if d==28:return a|(receipt(i,a)<<8)
    t=a|(y<<8)|(mul(i,y)<<14)
    if d==22:t|=sq(20,t)*3<<20
    return t
def probes(d):
    if d==28:return [1<<j for j in range(18,28)]
    dual=[next(t for t in S if all(trace(mul(t,1<<j))==(k==j) for j in range(6))) for k in range(6)]
    return [t<<14 for t in dual[:4]]+[t<<8 for t in dual]
def theorem():
    C=[receipt(i,a) for i in S for a in actors]
    assert len(set(C))==945 and rank(C)==10
    rows=[[receipt(i,t) for t in A[4:]] for i in S]
    eq=[wedge(u,v) for L in rows for u,v in combinations(L,2)]
    assert rank(eq)==39
    # All six degrees of freedom are trace pairings. Prove it by
    # independence, verifying every restriction/ambient rank.
    forms=[]
    for b in S:
        def bil(u,v):return trace(mul(b,mul(u&15,v>>4)^mul(v&15,u>>4)))
        f=sum(bil(1<<j,1<<k)<<s for s,(j,k) in enumerate(combinations(range(10),2)))
        assert not any(p(f&t) for t in eq)
        assert rank([sum(bil(1<<j,1<<k)<<k for k in range(10)) for j in range(10)])==8
        forms.append(f)
    assert rank(forms)==6
    print('Restrictions',len(eq),'rank 39 of 45. All 63 nonzero alternating forms have rank 8.')
    for d in (20,22,28):
        R=probes(d);U=[1<<k for k in range(d)]
        assert rank(sum(chi(d,a,b)<<j for j,b in enumerate(U)) for a in U)==d
        for i in S:
            F=[live(d,i,e) for e in A]
            for j,k in product(range(8),repeat=2):
                assert chi(d,F[j],F[k])==chi(d,F[j],A[k])==B(A[j],A[k])
            for a in V:
                v=live(d,i,a)
                assert v&255==a
                if d!=20:assert not sq(d,v)
                assert sum(chi(d,t,v)<<j for j,t in enumerate(R))==receipt(i,a)
                for j,e in enumerate(A):assert live(d,i,a^e)==v^F[j]
        assert (d==28)==all(not chi(d,live(d,i,x)^x,live(d,j,y)^y)
                      for x,y in product(A[4:],repeat=2) for i,j in product(S,repeat=2))
        print('Lift',d,'all 63 embeddings, pulse/dual readout and sharing verified.')
    assert sq(20,live(20,32,17))
    assert all(turn(a,turn(a,z))==z for a,z in product(V,repeat=2))

def native(d):
    R=probes(d)
    payload=[1<<(j^4) for j in range(8)]
    ports=[*(f's{i}' for i in S),*(f'a{i}' for i in S),*(f'q{j}' for j in range(10)),*(f'p{j}' for j in range(8))]
    plan=ports
    ports=['unity','nullv','siteZ','first','second']+plan[126:]
    body=[f's{i} = '+('siteZ' if i==26 else 'unity') for i in S]+[f'a{i} = '+{25:'first',26:'second'}.get(i,'nullv') for i in S]
    body+=[f'z{i} = turn(a{i},s{i})' for i in S]
    r='z1'
    for i in range(2,64):body.append(f'l{i} = other({r},z{i})');r=f'l{i}'
    body+=['case packed = [l63]','case active = ['+','.join(f'z{i}' for i in S)+']']
    body+=[f'read b{j} = compare(q{j},packed)' for j in range(10)]
    body+=[f'read now{j} = compare(p{j},active)' for j in range(8)]
    body+=[f'u{i} = turn(a{i},z{i})' for i in S]
    body+=['case restored = ['+','.join(f'u{i}' for i in S)+']']
    body+=[f'read check{j} = compare({t},restored)' for j,t in enumerate(plan[126:])]
    out=[]
    for label in ('active','idle','misbound','stale','illegal'):
        initial=[1]*63;ops=[0]*63
        if label=='stale':initial[25]=live(d,26,17)^17^16
        elif label!='idle':ops[24 if label=='misbound' else 25]=live(d,26,16 if label=='illegal' else 17)
        data=[1,0,initial[25],ops[24],ops[25]]+R+payload
        assert len(ports)==len(data)==23
        H=[[chi(d,x,y) for x in data] for y in data]
        src=('model Bank {\n port ['+','.join(ports)+']\n compare = '+json.dumps(H,separators=(',',':'))+'\n}\n'+'\n'.join(body)+'\n').encode()
        with tempfile.TemporaryDirectory() as tmp:
            path=Path(tmp)/'Coupled.obl';path.write_bytes(src)
            if d==28 and label=='active':Path('Coupled.obl').write_bytes(src)
            o=json.loads(subprocess.check_output([os.environ['B'],'run',str(path)]))['payload']
        sha=hashlib.sha256(src).hexdigest();assert o['input']['source_sha256']==sha
        vals=o['result']['values']
        code=sum(vals[f'b{j}'][0]<<j for j in range(10))
        assert code==(0 if label=='idle' else 417)
        Z=[sum(vals[f'now{j}'][i-1]<<j for j in range(8)) for i in S]
        assert Z==[(a^z)&255 for a,z in zip(ops,initial)]
        assert (Z==[v&255 for v in initial]) == (label in ('idle','stale'))
        for j,t in enumerate(R+payload):assert vals[f'check{j}']==[chi(d,t,z) for z in initial]
        out.append([label,code,[i for i in S if Z[i-1]!=initial[i-1]&255],Z[25],sha])
    print('Native rank',d,[(r[0],r[1],r[2]) for r in out])
    return dict(body=hashlib.sha256('\n'.join(body).encode()).hexdigest(),trials=out)
if __name__=='__main__':
    theorem()
    out={d:native(d) for d in (20,22,28)}
    assert len(set(v['body'] for v in out.values()))==1
    Path('coupled.json').write_text(json.dumps(out,indent=1)+'\n')
