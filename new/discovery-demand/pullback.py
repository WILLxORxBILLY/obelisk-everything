"""Generate and check universal pullback certificates for Blueprint 25."""
from machine import *
from discover import Span,pack,finite_source,universal
def image(A,w):
    p=list(range(len(A[0])))
    for i in w:
        c=A['ABCDE^'.index(i)]
        p=[c[j] for j in p]
    return p
def ranklow(xs):
    B={}
    for x in xs:
        while x and x&-x in B:x^=B[x&-x]
        if x:B[x&-x]=x
    return len(B)
def check(A,mode,w,folder):
    n=len(A[0]);one=(1<<n)-1
    ends=image(A,w)
    p,q=sorted(set(ends))
    b=pack(i==p for i in ends)
    horizon=next(h for i,j,c,h in json.loads((folder/(mode+'-pairs.json')).read_text()) if (i,j)==(p,q) and c==1)
    B=Span([one,b]);queue=[('',b)];cost=0
    for pre,x in queue:
        if len(B)==n:break
        for label,a in zip('ABCDE^',A):
            y=pack((x>>i)&1 for i in a)
            cost+=1
            if B.add(y):queue.append((label+pre,y))
    assert len(B)==n and len(queue)==n-1
    # Direct re-evaluation of all concatenated words, then opposite-pivot elimination.
    values=[]
    for pre,x in queue:
        y=pack(i==p for i in image(A,pre+w))
        assert y==x
        values.append(y)
    assert ranklow([one]+values)==n
    for j in range(n):
        assert B.residual(1<<j)==0
    # Check both polarities on the native engine over the image column.
    col=[int(z==p) for z in ends]
    src='model Pull {\n port [p,q]\n compare = [2,1]\n}\n'
    src+=f'read one = {[1]*n}\nread side = {col}\nread flip = other(side,one)\n'
    src+='''read zero = other(side,side)
read together = change(flip,side)
prove force(zero,0,together,0)
prove force(zero,0,side,"free")
prove covers(flip,side)
prove covers(side,flip)
law = derive(flip,side)
prove derive(flip,side)
'''
    native(mode.title()+'Image',src)
    bound=len(w)+horizon+max(len(z) for z,x in queue)
    return dict(n=n,word=w,endpoints=[p,q],sideSize=b.bit_count(),suffixBound=horizon,
        prefixDepth=max(len(z) for z,x in queue),sufficientHorizon=bound,rank=len(B),attempts=cost,
        prefixes=[z for z,x in queue])
def dense(n):
    V=[(1<<n)-1]+[pack((i>>b)&1 for i in range(n)) for b in range(8)]
    assert ranklow(V)==9
    products=[]
    for i,x in enumerate(V):
        if len(V)==n: break
        for j in range(1,9):
            if len(V)==n: break
            if ranklow(V+[x&V[j]])>len(V):
                V.append(x&V[j]);products.append([i,j])
    assert len(V)==ranklow(V)==n
    return products
def main(folder):
    begin=time.perf_counter()
    _,raw,_=load();out={}
    for mode,w in [('stay','^^^^^^^^A^'),('sink','AACBEBDDC')]:
        result=check(complete(raw,mode),mode,w,folder)
        print({k:v for k,v in result.items() if k!='prefixes'})
        result['dense']=dense(result['n'])
        out[mode]=result
    c=Core()
    _,target,_=finite_source(c)
    c.close()
    stats=universal(target)
    data=json.loads((OUT/'universal.json').read_text())
    V=[0,(1<<231)-1]+[pack((x>>i)&1 for x in data['keys']) for i in range(10)]
    assert ranklow(V)==11
    for op,i,j in data['net']['nodes']:
        assert op=='change' and i<len(V) and j<len(V)
        V.append(V[i]&V[j])
    assert ranklow(V)==231 and stats['changes']==220
    print(stats,time.perf_counter()-begin)
    dump('basis.json',dict(modes=out,actual=stats))
if __name__=='__main__':main(Path(sys.argv[1]))
