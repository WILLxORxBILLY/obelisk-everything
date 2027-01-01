"""Find two independent named returns from the bank. No circuit reader in this path."""
import time,sys,os,functools,itertools,operator,json,random,collections
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'force-discovery'))
from discover import Core,Span,finite_source,native,pack,column,dump,OUT

def lin(vs,m):
    return functools.reduce(operator.xor,(v for i,v in enumerate(vs) if m>>i&1),0)
def solve(vs,t):
    # span lifting on original generators with a mask for each pivot
    piv={};kernel=[]
    for i,z in enumerate(vs):
        m=1<<i
        while z and z.bit_length() in piv:
            v,a=piv[z.bit_length()];m^=a;z^=v
        if z:piv[z.bit_length()]=z,m
        else:kernel.append(m)
    m=0
    while t:
        v,a=piv[t.bit_length()];t^=v;m^=a
    return m,kernel
def quotient(S,x):
    for i in sorted(S.basis,reverse=True):
        if x>>i&1:x^=S.basis[i]
    return x
def power(A,k):
    return Span(functools.reduce(operator.and_,p) for i in range(1,k+1) for p in itertools.combinations(A,i))
def indices(w):
    while w:
        i=w.bit_length()-1
        yield i
        w^=1<<i

class Session:
    def __init__(self,keys,header,core=None):
        self.H=header;self.c=core;self.keys=keys;self.events=[];self.nodes=[]
    def pivot(self,w,vs,k):
        # A hit is feasible when evaluation at that case is nonzero on the remaining kernel.
        available=functools.reduce(operator.or_,vs,0)
        hit=w&available
        n=len(self.keys);tag=f'Hit{len(self.events)}'
        if self.c:
            src=self.H+f'read w = {column(w,n)}\nread available = {column(available,n)}\nread hit = change(w,available)\npick = force(w,1,available)\nprove covers([w,available],hit)\n'
            val=native(tag,src)['values']['pick']
            if val['status']=='free':i=val['least_true']
            else:
                assert val['status']=='forced'
                i=val['least_witness'] if val['value'] else None
        else:i=(hit&-hit).bit_length()-1 if hit else None
        assert (i is None)==(not hit)
        rec=dict(node=len(self.nodes)-1,k=k,w=hex(w),trade=w.bit_count(),hits=hit.bit_count(),dim=len(vs),pivot=i)
        self.events.append(rec)
        if i is None:return None
        probes=[[0,(v>>i)&1] for v in vs]
        if self.c:
            rep=self.c(tag,records=[0,0],targets=[0,1],probes=probes)['repair']
            assert rep['minimum']==1
            j=rep['probes'][0]
        else:j=next(j for j,v in enumerate(probes) if v[1])
        rec.update(key=self.keys[i],ties=sum(v[1] for v in probes),selected=j)
        assert hit>>i&1 and probes[j][1]
        return i,j
    def divide(self,V,t,k,idx):
        S=Span();A=[v for v in V if S.add(v)]
        M=A[0];t&=M
        node=dict(answer=idx,k=k,domain=hex(M),rows=M.bit_count(),rank=len(S))
        self.nodes.append(node)
        if not S.residual(t):
            node['leaf']=True
            return dict(free=solve(V,t)[0])
        if not k:return None
        # K is exactly the affine selectors whose product with t is already free.
        ker=solve([quotient(S,v&t) for v in A],0)[1]
        vs=[lin(A,m) for m in ker]
        node['kernel']=len(vs)
        R=power(A,k)
        h=0
        while True:
            e=M^h
            B=Span([v&e for v in R.basis.values()])
            if not B.residual(t&e):break
            w=B.witness(t&e)&e
            assert (w&t).bit_count()%2 and not any((v&w).bit_count()%2 for v in R.basis.values())
            p=self.pivot(w,vs,k)
            if p is None:
                node['stalled']=True
                return None
            i,j=p;u=vs.pop(j)
            h^=u
            vs=[v^u if v>>i&1 else v for v in vs]
        assert not S.residual(h&t)
        node.update(still=e.bit_count(),selected=hex(h),remaining=len(vs))
        child=self.divide([v&e for v in V],t,k-1,idx)
        if child is None:return None
        return dict(free=solve(V,t&h)[0],active=solve(V,e)[0],child=child)
def inputs(core):
    H,d,contract=finite_source(core)
    keys=sorted(d)
    V=[2**len(keys)-1]+[pack(x>>i&1 for x in keys) for i in range(10)]
    T=[pack(d[x]>>j&1 for x in keys) for j in range(47)]
    return H,keys,V,T,contract
def lower(V,T):
    W=Span(V+T)
    for k in range(1,len(V)):
        D=power(V,k+1)
        gain=len(D)+len(W)-len(Span(list(D.basis.values())+T))-len(Span(V))
        if gain:
            return k,[i for i,t in enumerate(T) if Span(V).residual(t) and not D.residual(t)],gain
    raise ValueError('no rank gain')
def evaluate(V,x):
    v=lin(V,x['free'])
    return v if 'child' not in x else v^(lin(V,x['active'])&evaluate(V,x['child']))
def find(bank,core):
    H,K,V,T,meta=bank
    game=Session(K,H,core);rounds=[];paid=0
    # Two returns requested. Process the entire first nonempty named degree layer.
    for r in range(2):
        k,candidates,gain=lower(V,T)
        layer=[]
        for i in candidates:
            expr=game.divide(V,T[i],k,i)
            if expr is not None:
                assert evaluate(V,expr)==T[i]
                layer.append([i,expr])
        rounds.append(dict(budget=k,gain=gain,eligible=candidates,solutions=layer))
        if not layer:break
        idx,x=layer[0]
        paid+=k;V=V+[T[idx]]
    return dict(rounds=rounds,paid=paid,keys=K,nodes=game.nodes,events=game.events,contract=meta)
def verify(bank,r):
    H,K,V,T,_=bank
    names=['one']+[f'r{i}' for i in range(len(V)-1)]
    src=[H]+['read '+n+' = '+column(v,len(K)) for n,v in zip(names,V)]
    src+=['read zero = other(one,one)']
    def term(m):
        acc=[x for i,x in enumerate(names) if m>>i&1]
        return functools.reduce(lambda a,b:'other('+a+','+b+')',acc) if acc else 'zero'
    n=0
    def emit(x):
        nonlocal n
        if 'child' not in x:return term(x['free'])
        w=emit(x['child']);n+=1
        src.append(f'read g{n} = change({term(x["active"])},{w})')
        return 'other(g'+str(n)+','+term(x['free'])+')' if x['free'] else 'g'+str(n)
    for rd in r['rounds']:
        i,x=rd['solutions'][0]
        answer=emit(x)
        src+=['read a'+str(i)+' = '+answer,'read ref'+str(i)+' = '+column(T[i],len(K)),f'prove force(zero,0,other(a{i},ref{i}),0)']
        names.append(f'a{i}')
    assert n==r['paid']
    native('Recovered','\n'.join(src)+'\n')
def certificate(bank,r):
    H,K,V,T,_=bank
    first,second=[row['solutions'][0][0] for row in r['rounds']]
    A=V+[T[first]]
    S=Span(A);ids=[i for i,x in enumerate(T) if S.add(x)]
    C=power(A,3)
    basis=Span(C.basis.values())
    for i in ids:assert basis.add(T[i])
    piv=sorted(basis.basis)
    cert={}
    for i in ids:
        B=Span(list(C.basis.values())+[T[j] for j in ids if j!=i])
        w=B.witness(T[i])
        assert all(j in piv for j in indices(w))
        cert[i]=hex(w)
    assert second in ids and Span(V).residual(T[first])
    return dict(dual=cert,rows=piv,cubic=len(C),answers=ids)
def run():
    start=time.perf_counter()
    c=Core();bank=inputs(c)
    a=time.perf_counter()
    r=find(bank,c);b=time.perf_counter()
    assert len(r['rounds'])==2 and all(len(z['solutions'])==1 for z in r['rounds'])
    verify(bank,r)
    c.close()
    d=time.perf_counter()
    dump('certificate.json',certificate(bank,r))
    dump('result.json',r)
    end=time.perf_counter()
    print(json.dumps(dict(acquire=a-start,discovery=b-a,native_check=d-b,cert=end-d)))
if __name__=='__main__':run()
