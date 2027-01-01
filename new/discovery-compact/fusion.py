"""Feed the missing routing predicates back into static basis selection."""
from pairs import *
def augment(T,M):
    # Require all letter columns and their within-output overlaps as local
    # availability constraints. Redundant coordinates do not increase rank.
    constraints=[]
    for row in M[6:11]:
        constraints.extend(x for x in row if x)
        constraints.extend(x&y for x,y in itertools.combinations(row,2) if x&y)
    return {x:v|(pack(z>>x&1 for z in constraints)<<48) for x,v in T.items()}
def layers(g,M,m,finalize=finish,active=range(6)):
    # Discover a basis of outputs using minimum paired cost across the entire
    # nonzero span. No separate optimization of history coefficients.
    n,V=start(g);dec=decoder(n);D=[dec[i] for i in active]
    A=wires(g);J=Span(A);assert all(not J.residual(z) for row in M for z in row)
    @functools.lru_cache(None)
    def possible(x):return [] if not J.residual(x) else None
    def read(z):return n.parity([V[i] for i in express(z)])
    express=space(A)
    linear=[[0]*6]
    for row in M:
        linear.extend([[u^v for u,v in zip(t,row)] for t in linear])
    choices=[];work=0
    for i,t in enumerate(linear[1:],1):
        (p,_,edges),stats=split(t,possible)
        choices.append((p,i,edges));work+=stats['trials']
    piv=Span();basis=[];products=[];calls=[]
    for p,i,edges in sorted(choices):
        if not piv.add(i):continue
        basis.append(i)
        v=linear[i];u=[]
        for a,b in edges:
            x=read(v[a])
            if a==b:u.append(n.op('change',x,D[a]))
            else:
                h=n.op('other',x,D[b]);k=n.op('other',read(v[b]),D[a])
                u.append(n.op('other',n.op('change',h,k),read(v[a]&v[b])))
        products.append(n.parity(u))
        calls.append([i,edges])
    restore=space(basis)
    outputs=[n.parity([products[i] for i in restore(1<<j)]) for j in range(12)]
    return finalize(n,outputs,m),dict(chosen=calls,pairChoices=work,overlapQueries=possible.cache_info().misses)
def check_rank(M):
    # Flatten output and request into joint coordinates. Rank certificates
    # modulo constants use the all-zero unused row as the baseline.
    cols=sum(M,[])
    assert len(Span(cols))==45
    assert len(Span(cols+[(1<<1024)-1]))==46
    assert len(Span(sum(M[6:],[])))==10
    # Pulse contribution on each of the first five commands is the corresponding
    # unit vector. At pop it is that label plus pop. The 10 coefficients are free.
    for j in range(5):
        assert all(not M[6+j][a] for a in range(5) if j!=a)
    assert M[11][:5]==[0]*5 and M[11][5]==functools.reduce(int.__xor__,[t[5] for t in M[6:11]])
def main():
    T,(R,K,acc,m),M=contract();check_rank(M)
    rep=repeated(T);S=augment(shifted(T,rep),M)
    # Apply the previously derived cuts with minimum unaugmented cost.
    audit=json.loads(((Path(sys.argv[1]) if len(sys.argv)>1 else here/'pairs')/'bounds.json').read_text())
    estimates=[]
    for cost0,k,*_ in audit[1]:
        if cost0>audit[1][0][0]:break
        chunks,A,_=groups(S,k)
        paired,dims,trace=packpairs(A)
        g=assemble(S,k,rep,paired)
        static=verify(g,T)
        combined,stats=layers(g,M,m)
        routed=validate(combined,T,R,K,acc)
        print(k,static,routed)
        estimates.append((routed['change'],routed['other'],k,g,combined,dict(static=static,full=routed,mask=k,
            ranks=list(map(len,A)),paired=paired,capacities=dims,trial=trace,**stats)))
    _,_,_,g,net,report=min(estimates)
    assert report['full']['change']-report['static']['change']==4+24
    dump('trials.json',[a[-1] for a in estimates])
    dump('static.json',g);dump('net.json',net)
    apply_native(g,H,T)
if __name__=='__main__':main()
