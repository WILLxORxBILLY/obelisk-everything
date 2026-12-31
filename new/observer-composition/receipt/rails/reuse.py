"""One common F18 executor from the acquired address. No table lookup during reuse."""
from sense import *
sys.path.insert(0,str(here.parent.parent/'junction/machine'))
from three import ledger,spell,inv,source
from parallel import execute
from itertools import product
def gates(n):
    d=len(coords(n))-1
    A=[0]*(1<<d)
    for h,c,_,_ in paths(n):A[c]=h
    for i in axes(d):
        for k in range(len(A)):
            if k&i:A[k]^=A[k^i]
    used={x for x,h in enumerate(A) if h and x}
    for x in list(used):
        while x:
            used.add(x);x&=x-1
    active=d+2*n+1
    X=list(range(d,d+n));Y=list(range(d+n,d+2*n));status=active-1
    coeff=list(range(active,active+len(coords(n))))
    start=coeff[-1]+1
    D={1<<i:i for i in range(d)}
    w=[]
    for x in sorted(used):
        if x in D:continue
        D[x]=start+len(w)
        w.append((D[x],D[x&-x],D[x&(x-1)],'A'))
    last=start+len(w)
    for mask,v in enumerate(A):
        for j,k in enumerate(coeff):
            if (v>>j)&1:w.append((k,D[mask],'C') if mask else (k,'I'))
    z,s,t,l=range(last,last+4)
    def prod(y,a,b):
        return [(t,a,b,'A'),(y,t,'C'),(~t,a,b,'A')]
    f=[]
    for h,(i,j) in zip(coeff,combinations(range(n),2)):
        for u,v in [(i,j),(j,i)]:
            f+=[(s,X[u],Y[v],'A')]+prod(z,s,h)+[(~s,X[u],Y[v],'A')]
    act=[op for i in range(n) for op in prod(Y[i],z,X[i])]
    return l,w+f+[(status,z,'C')]+act+inv(f)+inv(w),len(D)-d,sum(v.bit_count() for v in A)
def pack(n,c,a,y,b=0):
    d=len(coords(n))-1
    return c+(a<<d)+(y<<(d+n))+(b<<(d+2*n))
def simulate(w,slots,pairs,width):
    X,Y=zip(*pairs)
    def cols(X):
        return [int(''.join(str((x>>j)&1) for x in X),2) for j in range(width)]
    R=execute(w,cols(X),slots,len(X),spell=spell)
    assert R[:width]==cols(Y) and not any(R[width:])
def batch(n):
    L,w,r,m=gates(n)
    N=len(coords(n))-1+2*n+1
    keys=list(paths(n))
    rows=[]
    for h,c,_,_ in keys:
        B=form(n,h)
        for a,y in (product(range(16),repeat=2) if n==4 else [(1,10),(4,11),(2,0),(h%63+1,c%64)]):
            b=B(a,y)
            rows.append((pack(n,c,a,y),pack(n,c,a,y^(a*b),b)))
    for j in range(0,len(rows),8192):simulate(w,L,rows[j:j+8192],N)
    res=ledger(L,w)
    if n==6:
        for j in range(0,len(keys),8192):
            K=keys[j:j+8192]
            for i,(a,y) in enumerate(coords(n)):
                basis=[(pack(n,c,a,y),pack(n,c,a,y^(a*((h>>i)&1)),(h>>i)&1)) for h,c,*_ in K]
                simulate(w,L,basis,N)
    res.update(cases=len(rows)+(len(keys)*len(coords(n)) if n==6 else 0),monomials=r,xorTerms=m,work=L-N,
               programBits=res['turns']*2*(L+2).bit_length(),positionBits=res['turns'].bit_length())
    return res

def native(n):
    L,w,_,_=gates(n)
    samples=json.loads((here/'sense.json').read_text())[str(n)]['outcomes']
    c=samples[0]['code']
    assert c==data[str(n)]['samples']['standard']['code']
    rows=[]
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)/'Apply.obl'
        for a,y in [(1,10),(4,10),(4,11),(1,14),(1,1)]:
            x=pack(n,c,a,y)
            src,ix,count=source(w,bytearray(1+((x>>i)&1) for i in range(L)),False,spell)
            p.write_bytes(src)
            resp=json.loads(subprocess.check_output([os.environ['B'],'run',str(p)]))['payload']
            assert resp['input']['source_sha256']==hashlib.sha256(src).hexdigest()
            v=resp['result']['values']
            assert len(v['r1'])==L and v['r5']==v['r1'] and all(v['r3']) and not any(v['r8'])
            ans=sum(b<<j for j,b in enumerate(v['r1']))
            b=form(n,standard(n))(a,y)
            assert ans==pack(n,c,a,y^(a*b),b)
            rows.append([a,y,b,y^(a*b),count,resp['input']['source_sha256']])
            print('Apply',n,rows[-1],flush=True)
    return rows
if __name__=='__main__':
    if 'native' in sys.argv:
        for n in (4,6):
            (here/f'apply{n}.json').write_text(json.dumps(native(n),indent=2)+'\n')
    else:
        result={}
        for n in (4,6):
            result[n]=batch(n)
            print(n,result[n],flush=True)
        (here/'reuse.json').write_text(json.dumps(result,indent=2)+'\n')
