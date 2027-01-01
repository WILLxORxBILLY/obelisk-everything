"""Fifth native turn and literal two-call switch format of Blueprint 28."""
import sys,json,pathlib
from pathlib import Path
base=Path(__file__).resolve().parent
sys.path.insert(0,str(base.parent/'dynamic23'))
from history import *
from collections import Counter
cell=json.loads((base/'core/cell.json').read_text())
pack=lambda a:sum(int(v)<<i for i,v in enumerate(a))
def orbit(actions):
    q=pack(cell['signs']);paths={q:[]};Q=[q]
    for v in Q:
        for a,N in enumerate(actions):
            u=pack(v>>i&1 for i in N)
            if u not in paths:paths[u]=[a]+paths[v];Q.append(u)
    return Q,paths
def local(exe):
    initial=(base/'core/Cell.obl').read_text().split('refute reuse(cell')[0]
    menu=array('turn('+a+')'for a in ['p0','p4','p5','p2','bridge'])
    L=['bridge = other(p0,p5)','case image4 = '+array('turn(bridge,z%d)'%i for i in range(16))]
    L+=['read act4p%d = compare(p%d,image4)'%(i,i)for i in range(8)]
    L+=['refute reuse(cell,signs,'+menu+')','prove reuse(cell,[o0,o1,o2,o3,o4,o5,o6,o7],'+menu+')',
        'refute compile(cell,signs,'+menu+',15)','prove compile(cell,signs,'+menu+',16)']
    vals,out=run(exe,'FiveTurns',initial+'\n'.join(L)+'\n')
    names=list(zip(*(vals['o%d'%i]for i in range(8))))
    A=[[names.index(t)for t in zip(*(vals['act%dp%d'%(k,i)]for i in range(8)))]for k in range(5)]
    assert A[:4]==cell['actions'] and all(sorted(n)==list(range(16))for n in A)
    assert A[-1]==[x^(5 if pair(g,33)else 0)for x,g in enumerate(cell['states'])]
    old,_=orbit(A[:4]);Q,paths=orbit(A)
    for S in [old,Q]:
        assert all(not(x&1)and x.bit_count()==6 for x in S)
        print('orbit, dimension, difference rank',len(S),rank(S),rank([x^Q[0]for x in S]))
    assert [len(Q),rank(Q),rank([v^Q[0]for v in Q])]==[180,14,14]
    idx=Span();sel=[]
    for i,v in enumerate(Q):
        if idx.add(v^Q[0]):sel.append(i)
    M=[pack((j&k)==k for j in range(16))for k in range(1,15)]
    witness=[idx.get(x)for x in M]
    assert all(mix(idx.cols,t)==u for t,u in zip(witness,M))
    print('14 contrasts from shortest words, indices',sel,'length counts',sorted(Counter(len(a)for a in paths.values()).items()))
    return dict(actions=A,truth=Q,paths=list(paths.values()),selected=sel,monomials=M,transforms=witness,native=out)
# The following route, encode and parse functions reproduce the pinned compiler/route.py.
def route(edges,pad=0):
    """Uniform graph-to-program compiler. Emits an adjacent-switch word and a cut tape."""
    if any(a==b for a,b in edges) or pad<0:raise ValueError('remove graph loops first')
    m=len(edges)+pad
    if m==0:raise ValueError('use the empty graph identity')
    dest=[(u,2*i+j) for i,e in enumerate(edges) for j,u in enumerate(e)]
    extra=1+max((v for v,_ in dest),default=-1)
    for i in range(pad):
        for j in (0,1):dest.append((extra,2*(len(edges)+i)+j))
    # Stable insertion sort. The receiving machine sees no endpoint labels.
    ops=[]
    for i in range(1,len(dest)):
        j=i
        while j>0 and dest[j-1][0]>dest[j][0]:
            dest[j-1],dest[j]=dest[j],dest[j-1];ops.append(j-1);j-=1
    cuts=[int(u!=v) for (u,_),(v,_) in zip(dest,dest[1:])]
    return encode(m,ops,cuts)
def encode(m,ops,cuts):
    w=(2*m-1).bit_length()
    return '1'*m+'0'+'1'*len(ops)+'0'+''.join(format(i,f'0{w}b') for i in ops)+''.join(map(str,cuts))
def parse(s):
    m=s.find('0');n=s.find('0',m+1)-m-1
    if m<=0 or n<0 or set(s)-set('01'):raise ValueError('syntax')
    w=(2*m-1).bit_length();k=m+n+2
    if len(s)!=k+n*w+2*m-1:raise ValueError('length')
    ops=[int(s[j:j+w],2) for j in range(k,k+n*w,w)]
    if any(i>=2*m-1 for i in ops):raise ValueError('invalid adjacent swap')
    return m,ops,list(map(int,s[k+n*w:]))+[1]
def exchange(path,inputs,op):
    m,ops,cuts=parse(path);R=[u for u in inputs for _ in range(2)]
    for i in ops:
        x,y=R[i:i+2];p=op(x,y);r=op(y,p);l=op(p,r)
        R[i:i+2]=l,r
    O=[];G=[]
    for x,c in zip(R,cuts):
        G.append(x)
        if c:O.append(reduce(op,G));G=[]
    return O+[reduce(op,inputs)]
def columns(path):
    m,_,_=parse(path)
    a,b=[cell['signs'].index(i)for i in range(2)]
    def observe(v):
        return exchange(path,[cell['signs'][[a,b][v>>i&1]]for i in range(m)],xor)
    unit=pack(observe(0))
    return [unit^pack(observe(1<<i))for i in range(m)]
def control(path):
    m,_,_=parse(path)
    return [pack(exchange(path,[x>>i&1 for i in range(m)],xor))for x in range(1<<m)]
def native_routes(exe,paths):
    L=['model Routes { case 16 }','read zero = '+array([0]*16)]
    def read(expr):
        n='w'+str(len(L));L.append('read '+n+' = '+expr);return n
    X=[read(array(cell['signs'][cell['signs'].index(i>>j&1)]for i in range(16))) for j in range(4)]
    def op(a,b):return read('other('+a+','+b+')')
    expected={}
    for k,path in paths.items():
        m,_,_=parse(path);assert m<=4
        Y=exchange(path,X[:m],op)
        L+=['prove derive('+array(X[:m])+','+Y[0]+')',
            ('prove' if rank(columns(path))==m else 'refute')+' covers('+array(Y)+','+array(X[:m])+')',
            'prove force(zero,0,'+plus(Y[:-1])+',0)']
        expected[k]=Y
    vals,out=run(exe,'Routes','\n'.join(L)+'\n')
    cases={}
    for k,Y in expected.items():
        path=paths[k];C=columns(path);m=len(C)
        D=list(map(pack,zip(*(vals[n]for n in Y))))
        assert D==control(path)*(16>>m)
        assert [D[0]^D[1<<i]for i in range(m)]==C
        cases[k]=dict(path=path,columns=C,observed=D[:1<<m],rank=rank(C))
        print(k,C,rank(C))
    return dict(cases=cases,native=out)
if __name__=='__main__':
    exe=Path(sys.argv[1]).resolve()
    save('orbit.json',local(exe))
    tri=[(0,1),(1,2),(2,0)]
    paths=dict(triangle=route(tri),square=route([(0,1),(1,2),(2,3),(3,0)]),
               triple=route([(0,1)]*3),pad=route(tri,1),loop=encode(1,[],[0]))
    save('routed.json',native_routes(exe,paths))
