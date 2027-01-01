"""Compile from a binary response relation without reading the atlas or circuit."""
from rebase import *
from simplify import share
import struct,hashlib
def separate(y):
    n=len(y).bit_length()-1;d=max(y).bit_length()
    assert 1<<n==len(y)
    first={};moves=set();witness={}
    for x,r in enumerate(y):
        z=x^first.setdefault(r,x);moves.add(z)
        if z and not z&(z-1):witness.setdefault(z.bit_length()-1,[first[r],x])
    requests=sorted(witness)
    state=[i for i in range(n) if i not in requests]
    assert len(moves)==1<<len(requests) and all(not (x&maskof(state)) for x in moves)
    def scatter(bits):
        return [sum(((v>>j)&1)<<b for j,b in enumerate(bits)) for v in range(1<<len(bits))]
    T=[[y[x^a] for x in scatter(state)] for a in scatter(requests)]
    copies=[i for i,t in enumerate(T) if T.count(t)>1]
    silent,={tuple(T[i]) for i in copies}
    channels=[i for i in range(len(T)) if i not in copies]
    var=functools.reduce(int.__or__,(u^v for t in T for u,v in zip(t,silent)))
    fixed=[i for i in range(d) if not var>>i&1]
    dynamic=[i for i in range(d) if var>>i&1]
    M=[[pack((r^s)>>j&1 for r,s in zip(T[i],silent)) for i in channels] for j in dynamic]
    # Find a minimum support basis of all changing columns.
    basis=Span();J=[]
    flat=[sum(w<<(k*len(silent)) for k,w in enumerate(col)) for col in M]
    freq=[sum(bool(w) for w in row) for row in M]
    for j in sorted(range(len(M)),key=lambda j:(freq[j],j)):
        if basis.add(flat[j]):J.append(j)
    # Use the largest gap in request support to distinguish the sparse channels.
    sizes=sorted(set(freq[j] for j in J))
    gap,lo=max((b-a,a) for a,b in zip(sizes,sizes[1:]))
    J.sort(key=lambda j:(freq[j]<=lo,j))
    MM=[M[j] for j in J];lifter=space([flat[j] for j in J])
    lift=[lifter(t) for t in flat]
    # The idle responses of the varying outputs are linear combinations of state bits.
    constant=space([(1<<len(silent))-1]+[pack(x>>i&1 for x in range(len(silent))) for i in range(len(state))])
    idle=[constant(pack(s>>j&1 for s in silent)) for j in dynamic]
    assert None not in idle
    bank={x:pack(v>>j&1 for j in fixed) for x,v in enumerate(silent)}
    bank={x:v for x,v in bank.items() if v}
    detail=dict(state=state,requests=requests,active=channels,unchanged=copies,
         collisionDifferences=sorted(moves),samples=witness,outputs=d,static=fixed,varying=dynamic,
         basis=[dynamic[i] for i in J],supports=freq,boundary=lo,restore=lift,idle=idle,live=len(bank))
    return bank,MM,detail
def maskof(seq):return sum(1<<i for i in seq)
def install(net,layout):
    state=layout['state'];requests=layout['requests']
    out=Net(len(state+requests))
    V=[0,1]+[i+2 for i in state+requests]
    for op,a,b in net['nodes']:V.append(out.op(op,V[a],V[b]))
    out.roots=[V[j] for j in net['roots']]
    return out.result()
def rebuild(n,Z,m):
    res=[0]*m['outputs']
    for i,j in enumerate(m['static']):res[j]=n.roots[i]
    for j,c,w in zip(m['varying'],m['idle'],m['restore']):
        res[j]=n.parity([i+1 for i in c]+[Z[t] for t in w])
    n.roots=res
    return install(n.result(),m)
def verify_all(net,Y):
    k=net['k'];N=1<<k
    A=evalnet(net,N,[pack(x>>i&1 for x in range(N)) for i in range(k)])
    assert all(A[r]==pack(v>>i&1 for v in Y) for i,r in enumerate(net['roots']))
    return dict(products=net['ands'],xor=len(net['nodes'])-net['ands'])
def synth(Y):
    T,M,d=separate(Y)
    assert (len(d['state']),len(d['requests']),len(d['static']),len(d['basis']))==(10,3,47,12)
    rep=repeated(T);S=shifted(T,rep)
    # All cuts: use the preceding rank recipe for a first upper bound.
    from tensor import cuts
    first=cuts(S)[0][1];B=groups(S,first)[1]
    p,_,_=packpairs(B)
    bound=assemble(S,first,rep,p)['ands']
    audit=scan(T,bound)
    assert audit[1][0][0]==bound<audit[0][0][0]
    # Derive the additional reply constraints from sparse request directions.
    auxiliary=[]
    for row in [r for r in M if sum(bool(x) for x in r)<=d['boundary']]:
        auxiliary.extend(x for x in row if x)
        auxiliary.extend(x&y for x,y in itertools.combinations(row,2) if x&y)
    S={x:v|(pack(z>>x&1 for z in auxiliary)<<48) for x,v in S.items()}
    options=[]
    for cost,k,*_ in audit[1]:
        if cost>bound:break
        _,A,_=groups(S,k)
        p,_,_=packpairs(A)
        g=assemble(S,k,rep,p);verify(g,T)
        options.append((g['ands'],k))
    _,k=min(options)
    log,A,trace=descend(S,k)
    E,dims=intersections(A);checks=[]
    for j in range(len(E)):
        p=fill(A,E[j:]+E[:j])
        if len(p)<sum(dims)//2:continue
        g=assemble(S,k,rep,p,log)
        verify(g,T)
        net,bill=layers(g,M,d,finalize=rebuild,active=d['active'])
        checks.append([j,net['ands'],bill['pairChoices']])
        if net['ands']==g['ands']+4+24:break
    net,linear=share(net)
    d.update(upper=bound,candidates=options,shears=log,attempts=checks,cost=verify_all(net,Y),linear=linear)
    return net,d
def main():
    payload=Path(sys.argv[1]).read_bytes()
    y=list(struct.unpack('<'+'Q'*(len(payload)//8),payload))
    g,r=synth(y);print(r)
    r['source']=hashlib.sha256(payload).hexdigest()
    dump('reading.json',r);dump('net.json',g)
if __name__=='__main__':main()
