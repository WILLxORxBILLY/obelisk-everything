"""Independent span, coding and native checks of the stream machine."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from stream import *
def mul(x,u):return sum(u<<(8*i)for i in indices(x))
def gains(xs):
    B=Span()
    return [int(B.add(x)) for x in xs]
def testwalk(b,xs):
    n=b+1
    acts=encode(b,xs)
    got=machine(acts)
    W0=[Span(),Span()];D=start(b);expected='1'
    for x in [0]+xs:
        for full in range(2):
            seq=cols(x,n,full)
            if full:seq=[sum(mix(form,(h>>(8*i))&255)<<(8*i) for i in range(n)) for h in seq]
            expected+=''.join(str(int(W0[full].add(h)))for h in seq)
        D,_=advance(D,x)
    expected+=''.join(map(str,flatten(D)))
    assert got==expected
    return dict(b=b,blocks=xs,inputBits=acts,outputBits=got)
def independent(D,b):
    return [e^D[j] for j,e in enumerate(start(b)) if e!=D[j]]
def verify(b):
    U=sizes(b);g=U[b,0];p=circuit(b)
    codes=set()
    if b<=5:
        for k in range(g):
            D=unpack(b,k,U)
            assert pack(D,U)==k
            B=Span(independent(D,b))
            words=[x for x in range(1<<b)if B.reduce(x)[0]==0]
            codes.add(tuple(words))
            for x in range(1<<b):
                E,d=advance(D,x)
                assert int(x not in words)==d
                assert E==unpack(b,pack(E,U),U)
                assert evaluate(p,flatten(D)+[x>>i&1 for i in range(b)])==flatten(E)+[d]
                assert all(mix(E,v)==0 for v in words+[x])
                assert len(independent(E,b))==len(B)+d
        assert len(codes)==g
    else:
        for k in [0,1,g//2,g-1]:assert pack(unpack(b,k,U),U)==k
    r=width(b);price=len(p['gates'])
    assert g==sum(gauss(b,k) for k in range(b+1))
    ok=g*(1<<b) if b<=5 else 0
    print('b states bits D products all-transitions-tested',b,g,(g-1).bit_length(),r,price,ok)
    return dict(b=b,states=str(g),bits=(g-1).bit_length(),register=r,paid=price,checked=ok)
def gauss(b,k):
    f=lambda j:__import__('math').prod((1<<(j-i))-1 for i in range(k))
    return f(b)//f(k)
def native(b):
    U=sizes(b);p=circuit(b)
    S=[unpack(b,k,U) for k in range(U[b,0])]
    data0=[]
    for D in S:
        for x in range(1<<b):
            E,d=advance(D,x)
            # Materialize the actual past, including the all-zero initial block.
            past=independent(D,b)
            grants=testwalk(b,past+[x])['outputBits']
            assert int(grants[-width(b)-16])==d
            data0.append((flatten(D)+[x>>i&1 for i in range(b)],flatten(E)+[d]))
    L=['model Basis { case %d }'%len(data0)]
    nodes=['x'+str(i)for i in range(width(b)+b)]
    for j,name in enumerate(nodes):L.append('read '+name+' = '+array([v[j] for v,_ in data0]))
    def expr(z):return plus(nodes[i]for i in z)
    for j,(l,r) in enumerate(p['gates']):
        name='g'+str(j)
        L.append('read '+name+' = change('+expr(l)+','+expr(r)+')')
        nodes.append(name)
    L+=['read zero = other(x0,x0)']
    for j,u in enumerate(p['outputs']):
        L+=['read y%d = '%j+expr(u),'read ref%d = '%j+array([v[j]for _,v in data0]),
            'read error%d = other(y%d,ref%d)'%(j,j,j),'prove force(zero,0,error%d,0)'%j]
    signal='y'+str(width(b));full=nodes[:width(b)+b]
    L+=['prove force(zero,0,'+signal+',"free")','prove force(zero,1,'+signal+',"infeasible")',
        'refute covers('+array(full[-b:])+','+signal+')','prove covers('+array(full)+','+signal+')']
    for j in range(width(b)):L.append('refute covers('+array(full[:j]+full[j+1:])+','+signal+')')
    v,ans=run(pathlib.Path(sys.argv[1]).resolve(),'Rank'+str(b),'\n'.join(L)+'\n')
    assert ans['cost']['checker']==len(p['gates'])
    assert all([v['y'+str(i)][k]for i in range(len(y))]==y for k,(_,y) in enumerate(data0))
    return ans
if __name__=='__main__':
    assert rank(form)==8
    assert H==[[0,135,163,135,0,132,0,164],[128,164,0,135,0,132,0,164]]
    assert rank([135,132,164,163])==rank([135,132,164,163,128,35])==4
    assert rank([128,35,163])==2 and 128^35==163
    assert all(machine(x)=='0' for x in ['', '1','0','10','100','110'+'1'*135,encode(2,[2])[:-1],encode(2,[2])[:3]+encode(2,[2])[-135:]])
    samples=[testwalk(b,xs)for b,xs in [(3,[3,5,6,1]),(2,[1,0,3]),(6,[7,11,12,35,38,43]),(10,[39,58,233,612,987,0])]]
    levels=[verify(b)for b in [1,2,3,4,5,6,7,8,10,12,16,24,32]]
    save('stream.json',dict(samples=samples,levels=levels,native=[native(2),native(3)]))
