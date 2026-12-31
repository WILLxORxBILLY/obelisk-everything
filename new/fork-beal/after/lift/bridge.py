"""From actual PairFold equalities to literal ordered CNFs. No inverse in the encoder."""
from pathlib import Path
from itertools import product
import gzip,hashlib,sys,json
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
import pair as p
b=12
k=21*b
def gamma(n):
    return '0'*(n.bit_length()-1)+bin(n)[2:]

def compile_equalities(A,rhs):
    # Variables 0..251 are cell bits, low to high within a cell.
    add=[]
    clauses=[]
    for row,t in zip(A,rhs,strict=True):
        assert min(row)>=0 and t>=0
        cols=[[] for _ in range(max(t.bit_length(),(sum(row)*4095).bit_length())+1)]
        for j,v in enumerate(row):
            for s in range(v.bit_length()):
                if v>>s&1:
                    for i in range(b):
                        cols[i+s].append(b*j+i)
        for i,col in enumerate(cols):
            while len(col)>1:
                inputs=[col.pop() for _ in range(min(3,len(col)))]
                idx=k+2*len(add)
                add.append(inputs)
                col.append(idx)
                cols[i+1].append(idx+1)
                for x in product(range(2),repeat=len(inputs)):
                    guards=[(v,1-y) for v,y in zip(inputs,x)]
                    for j in range(2):
                        clauses.append(guards+[(idx+j,(sum(x)>>j)&1)])
            if col:clauses.append([(col[0],t>>i&1)])
            elif t>>i&1:clauses.append([])
    n=k+2*len(add)
    q=(n-1).bit_length()
    body=''.join(gamma(len(c)+1)+''.join(format(i,f'0{q}b')+str(y) for i,y in c) for c in clauses)
    return gamma(n)+gamma(k)+gamma(len(clauses)+1)+body,add

def parse(s,prefix=k):
    i=0
    def get(w):
        nonlocal i
        i+=w
        return int(s[i-w:i],2)
    def pos():
        z=0
        while get(1)==0:z+=1
        return (1<<z)+get(z) if z else 1
    n=pos()
    assert pos()==prefix
    w=(n-1).bit_length()
    clauses=[[(get(w),get(1)) for _ in range(pos()-1)] for _ in range(pos()-1)]
    assert i==len(s) and all(0<=j<n for c in clauses for j,y in c)
    return n,clauses

def model(x,add):
    a=[z>>i&1 for z in x for i in range(b)]
    for row in add:
        u=sum(a[j] for j in row)
        a.extend([u&1,u>>1])
    return a

def check(cs,a):
    return all(any(a[i]==y for i,y in c) for c in cs)

def case(label,S,rhs,models,bad,drop=None):
    A=p.system(S)
    if drop is not None:
        A.pop(11+drop)
        rhs=rhs.copy()
        rhs.pop(11+drop)
    s,add=compile_equalities(A,rhs)
    n,cs=parse(s)
    assert n==k+2*len(add)
    good=[]
    for x in models:
        a=model(x,add)
        assert p.apply(A,x)==rhs and check(cs,a)
        good.append(''.join(map(str,a)))
        a[-1]^=1
        assert not check(cs,a)
    assert all(not check(cs,model(x,add)) and p.apply(A,x)!=rhs for x in bad)
    assert len(set(a[:k] for a in good))==len(models)
    # One literal sample per type with the complete extensions, no input pinning.
    path=root/(label+'.cnf.gz')
    if '--write' in sys.argv:path.write_bytes(gzip.compress(s.encode(),mtime=0))
    assert gzip.decompress(path.read_bytes()).decode()==s
    print(label,n,len(cs),len(s),'confirmed models',len(good))
    return dict(label=label,taps=S,bits=len(s),variables=n,clauses=len(cs),adders=len(add),
                literals=sum(map(len,cs)),models=good,rhs=rhs,sha=hashlib.sha256(s.encode()).hexdigest())

def run():
    cases=[]
    rec=json.loads((root/'native/runs.json').read_text())['schedule'][0]
    S=rec['taps']
    x=rec['source']
    rhs=p.margins(x)[:-1]+[v for r in rec['records'] for v in r['payload']]
    assert all(r['confirmed']==[1,1] for r in rec['records'])
    assert rhs==p.vector(x,S)
    cases.append(case('acquired',S,rhs,[x],[x[::-1]]))
    a=json.loads((root/'star.json').read_text())[0]
    x=a['center']
    S=a['taps']
    y=a['rows'][0]['cells']
    r=p.vector(x,S)
    g=p.vector(y,S)
    assert r[:11]+r[12:]==g[:11]+g[12:] and r[11]!=g[11]
    cases.append(case('centre',S,r,[x],[y]))
    from math import gcd
    v=[b-a for a,b in zip(x,y)]
    assert gcd(*v)==1 and v[1]==25 and x[1]==0 and x[2]==25 and v[2]==-25
    cases.append(case('missing',S,r,[x,y],[],0))
    cases.append(case('substitute',S,g,[y],[x]))
    r[11]=1
    N=p.casepair(S)
    assert any(u%N['divide'] for u in p.apply(N['inverse'],r))
    cases.append(case('empty',S,r,[],[x,y]))
    return cases

if __name__=='__main__':
    s=json.dumps(run(),separators=(',',':'))+'\n'
    path=root/'bridge.json'
    if '--write' in sys.argv:path.write_text(s)
    assert path.read_text()==s
    print('PASS forward equations, parsed clauses, witness and bit-flip controls')
