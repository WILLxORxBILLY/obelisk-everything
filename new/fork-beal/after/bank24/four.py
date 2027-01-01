"""Four-action normal form. Synthesize from actual local contrast coordinates."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bank import *
from itertools import chain
F,_=orbit(cell['actions'])
D=Span([f^F[0]for f in F])
A=[0xaaaa,0xcccc,0xf0f0,0xff00]
def discover():
    B=Span(A);net=[]
    def grow():
        for i in range(1,1<<len(B)):
            x=mix(B.cols,i)
            for j in range(i+1,1<<len(B)):
                z=x&mix(B.cols,j)
                if not D.reduce(z)[0] and B.add(z):
                    net.append([i,j]);return True
        return False
    assert len(D)==13
    while len(B)<13:assert grow()
    assert all(not B.reduce(z)[0]for z in D.cols)
    c=B.get(F[0]^(A[0]&A[3]))
    return net,B,c
net,B,c=discover()
def basis(R,S):
    pivot={};out=[]
    for v in R:
        for i in S:
            if v>>i&1:
                if i in pivot:v^=pivot[i]
                else:
                    pivot[i]=v
                    break
        else:out.append(v)
    assert len(out)+len(S)==len(R)
    return out
def codes(C,R):
    for S in chain([()],subsets(C,len(R))):
        K=basis(R,S)
        for f in product(range(13),repeat=len(S)):
            for mask in range(1<<len(K)):
                if S or mask:yield S,f,K,mask
def bound(path):
    C,R=scan(path);m=len(C);r=len(R)
    v=(1<<r)-1-4*m+sum(13**len(S)<<(r-len(S)) for S in subsets(C,r))
    sizes=list(Counter(C).values())
    return v,v+max(sizes)-1,v+int(max(sizes)>1)+sum(max(k-2,0) for k in sizes)
def eval4(path,Z):
    C,R=scan(path)
    for S,f,K,mask in codes(C,R):
        z=1
        for i,j in zip(S,f):z&=B.cols[j]>>Z[i]&1
        for j in indices(mask):z&=reduce(xor,(F[0]>>Z[i]&1 for i in indices(K[j])))
        yield z
def build(path,op):
    C,R=scan(path);m=len(C)
    raw=[['x'+str(4*i+j)for j in range(4)]for i in range(m)]
    L=[]
    for v in raw:
        u=v[:]
        for x,y in net:u.append(op([u[i]for i in indices(x)],[u[j]for j in indices(y)]))
        L.append(u)
    # Needed pure contrast tensors.
    T={}
    for S in subsets(C,len(R)):
        for f in product(range(13),repeat=len(S)):
            h=L[S[-1]][f[-1]]
            T[S,f]=h if len(S)==1 else op([T[S[:-1],f[:-1]]],[h])
    # One shared correction for the first site of all repeated classes.
    classes=[[i for i,x in enumerate(C) if x==h]for h in dict.fromkeys(C)]
    def diagonal(J):
        J=sorted(J)
        assert len(J)==len({C[i]for i in J})>0
        w=[op([raw[i][0]for i in J],[raw[i][3]for i in J])]
        for i,j in combinations(J,2):w+=[T[(i,j),(0,3)],T[(i,j),(3,0)]]
        return w
    starts=[g[0] for g in classes if len(g)>1]
    common=diagonal(starts)if starts else []
    extra={i:diagonal([i])[0] for g in classes for i in g[2:]}
    H=[]
    for row in R:
        I=list(indices(row))
        J=[g[int(g[0] in I)] if len(g)>1 else g[0]
           for g in classes if len(g)>1 or g[0] in I]
        w=common+diagonal(J)
        w+=[extra[i]for i in I if i in extra]
        w+=[L[i][k]for i in I for k in indices(c)]
        H.append(w)
    V=Span(R);outputs=[]
    for S in chain([()],subsets(C,len(R))):
        K=basis(R,S)
        h=[sum([H[i] for i in indices(V.get(k))],[])for k in K]
        for f in product(range(13),repeat=len(S)):
            a={0:[T[S,f]] if S else []}
            if S:outputs.append(a[0])
            for t in range(1,1<<len(K)):
                b=t&(t-1);j=(t^b).bit_length()-1
                a[t]=[op(a[b],h[j])]if a[b]else h[j]
                outputs.append(a[t])
    return outputs
def verify(path):
    C,R=scan(path);m=len(C)
    raw={};full=(1<<(16**m))-1
    for k in range(4*m):raw['x'+str(k)]=full//(1+(1<<(1<<k)))<<(1<<k)
    truth={}
    for i in range(m):
        for j,v in enumerate(B.cols+[F[0]]):
            truth[i,j]=reduce(xor,(reduce(int.__and__,(raw['x'+str(4*i+k)]^(0 if t>>k&1 else full)for k in range(4)))for t in indices(v)),0)
    cost=0
    def linear(X):return reduce(xor,(raw[x]for x in X),0)
    def op(x,y):
        nonlocal cost
        h='g'+str(cost);cost+=1;raw[h]=linear(x)&linear(y);return h
    out=build(path,op)
    for z,(S,f,K,mask) in zip(out,codes(C,R),strict=True):
        t=full
        for i,j in zip(S,f):t&=truth[i,j]
        for j in indices(mask):t&=reduce(xor,(truth[i,13]for i in indices(K[j])))
        assert linear(z)==t
    assert cost==bound(path)[2] and len(out)==bound(path)[0]+4*m
    print('four turns',C,'cells',16**m,'outputs',len(out),'rank floor, lower, paid',bound(path))
def native(path,exe,name='Parallel'):
    C,R=scan(path);m=len(C);size=16**m
    u=['model %s { case %d }'%(name,size)]
    for i in range(4*m):u.append('read x%d = '%i+array(k>>i&1 for k in range(size)))
    G=[]
    def op(x,y):
        n='g'+str(len(G));G.append(n)
        u.append('read '+n+' = change('+plus(x)+','+plus(y)+')')
        return n
    out=build(path,op)
    for i,t in enumerate(out):u.append('read y%d = '%i+plus(t))
    want=list(zip(*(eval4(path,[k>>(4*i)&15 for i in range(m)])for k in range(size))))
    u+=['read zero = other(x0,x0)','read target = '+array(want[0]),'prove force(zero,0,other(target,y0),0)',
        'prove force(zero,0,y0,"free")','refute covers(y0,x0)','prove covers('+array('y'+str(i)for i in range(len(out)))+',x0)']
    val,r=run(exe,name,'\n'.join(u)+'\n')
    assert all(tuple(val['y%d'%i])==t for i,t in enumerate(want))
    assert r['cost']['checker']==bound(path)[2]
    return r
if __name__=='__main__':
    if sys.argv[1]=='test':
        X=json.loads(Path('data.json').read_text())['cases']
        print('local factors',net,'q = ad plus',c)
        for x in X.values():verify(x['path'])
        rec=native(X['double']['path'],Path(sys.argv[2]).resolve())
        tri=native(X['triple']['path'],Path(sys.argv[2]).resolve(),'Triple')
        save('four.json',dict(triple=tri,local=net,truth=B.cols,correction=c,bills={k:bound(x['path'])for k,x in X.items()},native=rec))
    else:
        path=input();G=[]
        def emit(x,y):
            k='g'+str(len(G));G.append(k)
            print(k,'= ('+'+'.join(x)+') * ('+'+'.join(y)+')')
            return k
        if sys.argv[1]=='compile':
            out=build(path,emit)
            for i,z in enumerate(out):print('out'+str(i),'=','+'.join(z))
        elif sys.argv[1]=='run':
            try:Z=ingest(path,input());print('1'+''.join(map(str,eval4(path,Z))))
            except ValueError:print(0)
        elif sys.argv[1]=='bounds':print(*bound(path))
