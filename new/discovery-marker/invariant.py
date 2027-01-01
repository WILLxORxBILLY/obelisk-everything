from route import *
def evalnet(net,N,inputs):
    A=[0,(1<<N)-1]+inputs
    for op,a,b in net['nodes']:A.append(A[a]^A[b] if op=='other' else A[a]&A[b])
    return A
def solve(A,x):
    B={}
    for j,z in enumerate(A):
        b=1<<j
        while z and z.bit_length() in B:
            u,v=B[z.bit_length()];z^=u;b^=v
        if z:B[z.bit_length()]=z,b
    b=0
    while x:
        if x.bit_length() not in B:return None
        u,v=B[x.bit_length()];x^=u;b^=v
    return [i for i in range(len(A)) if b>>i&1]
def obstruction(R,P,columns):
    # Every symmetric or asymmetric edge labelling with arbitrary intermediate signals.
    n=len(R)
    rows=[];rhs=[]
    for i,r in enumerate(R):
        for a,k in enumerate(r['next']+[r['parent'],-1,-1]):
            j=i+a*n
            if k<0 or a==4:
                rows.append(1<<j);rhs.append(0)
            if k>=0 and a<5:
                rows.append((1<<j)^(1<<(k+5*n)));rhs.append(0)
    for i,r in enumerate(R):
        if r['p'] is None:continue
        mask=0;j=i
        while j:
            mask^=1<<(j+5*n);j=R[j]['parent']
        rows.append(mask);rhs.append(r['p'])
    for p in [(2,1,0,3,4),(0,3,2,1,4)]:
        for i,w in enumerate(P):
            if not i:continue
            k=P.index(tuple(p[a] for a in w))
            if i<k:rows.append((1<<(i+5*n))^(1<<(k+5*n)));rhs.append(0)
    # Ranks of the forced constraints on every available XOR of current wires.
    A=Span();fit=[]
    for v in columns:
        if A.add(v):fit.append(pack(dot(v,r) for r in rows))
    b=pack(rhs)
    F=Span(fit)
    print("constraints",len(A),len(rows),len(F),F.residual(b)!=0)
    if F.residual(b):
        t=F.witness(b)
        check=0
        for i,r in enumerate(rows):
            if t>>i&1:check^=r
        assert not any(dot(v,check) for v in columns)
        return dict(rank=len(F),witness=hex(t),edges=hex(check),constraints=len(rows))

def main():
    d=json.loads(Path(sys.argv[1]).read_text())['5']
    Q=set(map(tuple,d['read']));L=set(d['roles'])
    R,K,_,_=meta()
    P=[tuple('ABCDE'.index(j) for j in r['h']) for r in R]
    q=pack(w in Q for w in P);s=[0]
    for i,r in enumerate(R[1:],1):
        j=r['parent'];s.append(s[j]^((q>>j)&int(r['last'] in L)))
    assert all(v==r['p'] for r,v in zip(R,s) if r['p']!=None)
    g=json.loads((Path(sys.argv[2])/'rank0.json').read_text())
    B=evalnet(g,len(R),[pack(x>>j&1 for x in K) for j in range(13)])
    W=solve(B,q);assert W is not None
    # Use only opcode-independent wires. The independent full test below
    # catches any accidental use of opcode or invalid-key assumptions.
    net=Net(13);net.nodes=list(g['nodes']);net.roots=list(g['roots'])
    y=net.parity(W);z=net.parity([net.roots[58+a] for a in sorted(L)])
    v=net.op('change',y,z)
    cur=net.parity(solve(B,pack(s)))
    net.roots+=[y,cur,net.op('other',cur,v)]
    cases=[];dt=[];nexts=[];state=[]
    for a in range(8):
        for i,r in enumerate(R):
            j=(r['next']+[r['parent'],-1,-1])[a]
            if j<0:j=i
            cases.append(K[i]+1024*a)
            dt.append(s[i]^s[j]);nexts.append(s[j]);state.append(s[i])
    N=len(cases);C=evalnet(net.result(),N,[pack(x>>j&1 for x in cases) for j in range(13)])
    assert C[y]==sum(q<<(a*len(R)) for a in range(8))
    assert C[v]==pack(dt) and C[cur]==pack(state) and C[net.roots[-1]]==pack(nexts)
    extra=solve(C[:15+len(g['nodes'])],pack(dt))
    print('extra',extra,'Q',len(W),'current',len(solve(B,pack(s))))
    D=dict(terms=W,current=solve(B,pack(s)),extra=extra,increment=sum(dt),rows=N,rank=net.cost(),others=len(net.nodes)-net.cost())
    D['lower']=obstruction(R,P,C[:15+len(g['nodes'])])
    assert D['lower'] and D['rank']==258 and extra is None
    dump('test.json',D)
    dump('active.json',net.result())
    src=H+''.join(f'read {k} = {column(b,N)}\n' for k,b in zip(['testbit','event','carried','goal'],[C[y],C[z],C[cur],C[net.roots[-1]]]))
    native('Symmetric',src+'''read nil = other(testbit,testbit)
read newlamp = other(carried,change(testbit,event))
prove force(nil,0,other(newlamp,goal),0)
prove covers([testbit,event,carried],goal)
prove derive([testbit,event,carried],goal)
''')
if __name__=='__main__':main()
