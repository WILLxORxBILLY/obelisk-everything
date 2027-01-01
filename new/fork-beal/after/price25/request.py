"""Resolve an actual common-future product by linear elimination and subset XOR."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from price import *
from translate import through

def difference(S,K,rows):
    # Enumerate no completions. Eliminate the S bits of the sign assignment.
    pivots={};equations=[];coords=Span(K)
    for row in rows:
        b=1
        for i in S:
            if row>>i&1:
                if i not in pivots:
                    pivots[i]=row,b
                    break
                a,d=pivots[i];row^=a;b^=d
        else:equations.append((coords.get(row),b))
    if len(pivots)<len(S):return []
    f=[int(all(dot(x,a)==b for a,b in equations))for x in range(1<<len(K))]
    for j in range(len(K)):
        for x in range(len(f)):
            if x>>j&1:f[x]^=f[x^(1<<j)]
    return [x for x,t in enumerate(f) if t]

def reading(path,mask,calls):
    C,R=scan(path);h=max(c.bit_length()for c in C)
    if mask<1 or mask>=1<<h:raise ValueError('row mask')
    if any(i<0 or i>=len(C) or j<0 or j>=4 for i,j in calls):raise ValueError('call')
    rows=[bits(C,h)[i]for i in indices(mask)]
    delta=[V.get(pack(u)^F[0]) for u in through(path,calls)]
    start=0
    for S in supports(C,len(R)):
        K=basis(R,S)
        ans=difference(S,K,rows)
        if ans:
            for f in product(*(indices(delta[i])for i in S)):
                j=0
                for t in f:j=13*j+t
                for a in ans:
                    idx=start+(j<<len(K))+a
                    assert idx
                    yield idx-1
        start+=13**len(S)<<len(K)

def cases(path,calls,native=None):
    C,R=scan(path);m=len(C);n=16**m
    G,Y,_=emit(path)
    test=range(n) if m<=4 else [((i*11939+3)**3)%n for i in range(256)]
    def lift(i,t):return pack(t>>(v>>(4*i)&15)&1 for v in test)
    prodw=[(1<<len(test))-1]+[lift(i,t) for i in range(m)for t in A]
    for a,b in G:prodw.append(vv(prodw,a)&vv(prodw,b))
    outs=[vv(prodw,t)for t in Y]
    # Independent table-driven action replay, then the actual switch expression.
    cells=[list(range(16))for i in C]
    for i,j in calls:cells[i]=[cell['actions'][j][z]for z in cells[i]]
    words=[lift(i,pack(effective(z)for z in v))for i,v in enumerate(cells)]
    phys=exchange(path,words,xor)
    tot=0;allsets=[]
    for mask in range(1,1<<len(phys)):
        ans=list(reading(path,mask,calls))
        assert len(ans)==len(set(ans))
        want=reduce(int.__and__,(phys[i]for i in indices(mask)))
        assert reduce(xor,(outs[j]for j in ans),0)==want
        allsets.append(ans);tot+=len(ans)
    print('route',path,'calls',calls,'inputs',len(test),'joint requests',len(allsets),'terms',tot)
    if not native:return
    # Native end-to-end check of a product on two sites, on the entire tap cube.
    assert m==2 and len(phys)==4
    def vector(a):return array(a>>i&1 for i in range(len(test)))
    def ln(t):return plus('w%d'%j for j in indices(t))
    src=['model Requests { case 256 }']
    for i,u in enumerate(prodw[:9]):src.append('read w%d = '%i+vector(u))
    for i,(a,b) in enumerate(G,9):src.append('read w%d = change('%i+ln(a)+','+ln(b)+')')
    src+=['read zero = other(w0,w0)','read blank = other(w0,w0)']
    for i,t in enumerate(Y):src.append('read y%d = '%i+ln(t))
    for i,T in enumerate(allsets,1):
        src+=['read ans%d = '%i+plus('y%d'%j for j in T)]
    src+=['read target = '+vector(phys[0]&phys[2]),
          'prove force(zero,0,other(target,ans5),0)',
          'prove force(zero,0,ans5,"free")','prove force(zero,1,ans5,"infeasible")',
          'refute derive([ans1],ans5)','refute derive([ans4],ans5)',
          'prove derive([ans1,ans4],ans5)']
    vals,rec=run(native,'Requests','\n'.join(src)+'\n')
    assert rec['cost']['checker']==len(G)
    for i,T in enumerate(allsets,1):
        assert pack(vals['ans%d'%i])==reduce(int.__and__,(phys[j]for j in indices(i)))
    save('requests.json',dict(native=rec,path=path,calls=calls,indices=allsets))
def check(exe):
    for m in range(1,5):
        path=route([(i,i+1) for i in range(m)]) if m<4 else route([(i,(i+1)%4)for i in range(4)])
        calls=[(i,(i+1)%4)for i in range(m)]+[(0,2)]
        cases(path,calls,exe if m==2 else None)
    for n,l in [(2,0),(3,0),(2,1),(3,3),(4,3)]:
        path=route([(0,1)]*n+[(1,2)]*l)
        cases(path,[(i,i%4)for i in range(n+l)]+[(0,1)])
    for args in [(0,[]),(8,[]),(1,[(0,4)]),(1,[(-1,0)])]:
        try:list(reading(route([(0,1)]),*args))
        except ValueError:pass
        else:raise AssertionError(args)
    print('PASS row-mask, fifth-action and site reversals')
if __name__=='__main__':
    sys.set_int_max_str_digits(0)
    if sys.argv[1]=='test':check(Path(sys.argv[2]).resolve())
    else:
        mask,*t=map(int,sys.argv[1:])
        if len(t)%2:raise ValueError('truncated call')
        print(*reading(input(),mask,list(zip(t[::2],t[1::2]))))
