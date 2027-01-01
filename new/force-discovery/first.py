"""All legal first changes in the required span. No circuit or proposed factors as input."""
from itertools import combinations
from discover import Span,pack,bits,finite_source,Core,dump,OUT,column,native,read
import json,time

def space(columns):
    piv={};ker=[]
    for i,c in enumerate(columns):
        z=1<<i
        while c and c.bit_length() in piv:
            v,w=piv[c.bit_length()];c^=v;z^=w
        if c:piv[c.bit_length()]=(c,z)
        else:ker.append(z)
    return piv,ker

def represent(piv,x):
    z=0
    while x:
        v,w=piv[x.bit_length()]; x^=v; z^=w
    return z

def combine(items,mask):
    x=0
    for i,c in enumerate(items):
        if mask>>i&1:x^=c
    return x

def step(V,T):
    # V[0] = one. Even on a promise, every affine product is affine plus
    # square-free terms with an alternating coefficient matrix of rank <= 2.
    pairs=list(combinations(range(len(V)-1),2))
    D=[V[i+1]&V[j+1] for i,j in pairs]
    W=Span(V+T)
    A=Span(V)
    assert len(A)==len(V)
    # Fully reduce to a *linear* quotient representative, including lower pivots.
    def quotient(x):
        for k in sorted(W.basis,reverse=True):
            if x>>k&1:x^=W.basis[k]
        return x
    _,ker=space([quotient(x) for x in D])
    dirs=len(Span(V+D))+len(W)-len(Span(V+D+T))-len(A)
    ret=dict(dimV=len(A),dimW=len(W),dimD=len(Span(V+D)),dimJoin=len(Span(V+D+T)),
             directions=dirs,quadraticColumns=len(D),kernel=ker,candidates=0,products=[])
    if not dirs:return ret
    assert len(ker)<=16 # outside this replay a resource stop would be unknown
    for mask in range(1,1<<len(ker)):
        q=combine(ker,mask)
        p=combine(D,q)
        if not A.residual(p):continue
        ret['candidates']+=1
        i,j=pairs[(q&-q).bit_length()-1]
        def row(k):
            return sum(1<<(b if k==a else a) for idx,(a,b) in enumerate(pairs)
                       if (q>>idx)&1 and k in (a,b))
        a,b=sorted([row(i),row(j)])
        exterior=pack((((a>>u)&(b>>v))^((a>>v)&(b>>u)))&1 for u,v in pairs)
        if exterior!=q:continue
        prod=combine(V[1:],a)&combine(V[1:],b)
        assert A.residual(prod) and not W.residual(prod)
        rep=represent(space(V+T)[0],prod)
        ret['products'].append(dict(factors=[a,b],given=rep%(1<<len(V)),answers=rep>>len(V)))
    return ret

def run():
    start=time.perf_counter()
    c=Core();head,t,_=finite_source(c);c.p.stdin.close();assert c.p.wait()==0
    keys=sorted(t)
    def arrays(keys):
        return ([2**len(keys)-1]+[pack(x>>j&1 for x in keys) for j in range(10)],
                [pack(t.get(x,0)>>j&1 for x in keys) for j in range(47)])
    V,T=arrays(keys)
    t1=time.perf_counter()
    live=step(V,T)
    t2=time.perf_counter()
    assert live['directions']==1 and live['products']
    chosen=live['products'][0]
    a,b=chosen['factors']
    A,B=combine(V[1:],a),combine(V[1:],b)
    P=A&B
    assert chosen['answers']==2 and chosen['given']==1<<10
    second=step(V+[P],T)
    cube=step(*arrays(range(1024)))
    assert second['directions']==cube['directions']==0
    t3=time.perf_counter()
    # Independent price witness, over the original input readings.
    # Elimination at the first target collision gives an even cancelling trade.
    w=Span(V).witness(T[1])
    idx=[i for i in range(len(keys)) if w>>i&1]
    assert len(idx)<=64
    def summands(m):return [j for j in range(10) if m>>j&1]
    def term(m):
        wires=[f'r{j}' for j in summands(m)]
        while len(wires)>1:wires[:2]=['other('+','.join(wires[:2])+')']
        return wires[0]
    n=len(keys)
    src=head+''.join(f'read r{j} = {column(x,n)}\n' for j,x in enumerate(V[1:]))
    src+=f'read ans = {column(T[1],n)}\nread left = {term(a)}\nread right = {term(b)}\n'
    src+=f'read paid = change(left,right)\nread costone = other(paid,{term(chosen["given"]>>1)})\n'
    src+='''read zero = other(r0,r0)
refute covers(left,ans)
refute covers(right,ans)
prove covers([left,right],ans)
prove derive([left,right],ans)
prove force(zero,0,other(costone,ans),0)
'''
    native('First',src)
    small=head+''.join(f'read r{j} = {[x>>i&1 for i in idx]}\n' for j,x in enumerate(V[1:]))
    small+=f'read ans = {[T[1]>>i&1 for i in idx]}\n'
    wires='['+','.join('r'+str(i) for i in range(10))+']'
    # Explicit cancellation certificate. Native zero-budget build returns the witness.
    small+=f'prove cancel({wires},{list(range(len(idx)))})\nrefute cancel([ans],{list(range(len(idx)))})\nrefute build({wires},[ans],0)\n'
    native('Trade',small)
    # Project to the four ordered profiles and have build independently solve the quotient.
    rows=list(dict.fromkeys(((A>>i)&1,(B>>i)&1,(T[1]>>i)&1) for i in range(n)))
    assert len(rows)==4
    four=head+''.join(f'read {name} = {list(col)}\n' for name,col in zip(['x','y','ans'],zip(*rows)))
    four+='refute build([x,y],[ans],0)\nprove build([x,y],[ans],1)\n'
    native('Quotient',four)
    def forced(x):return ((x&a).bit_count() & (x&b).bit_count() & 1)^((x&(chosen['given']>>1)).bit_count()&1)
    missed=[x for x in range(1024) if forced(x)!=(t.get(x,0)>>1&1)]
    assert all(x not in t for x in missed) and missed
    # Characterize the full-domain positive fibre from the target, then
    # recompute its indicator and test that the short form really fails.
    yes=[x for x in keys if t[x]&2]
    fixed=[(j,(yes[0]>>j)&1) for j in range(10) if len(set((x>>j)&1 for x in yes))==1]
    assert len(yes)==2**(10-len(fixed)) and len(fixed)==6
    allV,allT=arrays(range(1024))
    src=head+''.join(f'read r{j} = {column(v,1024)}\n' for j,v in enumerate(allV[1:]))
    src+=f'read zero = other(r0,r0)\nread one = {column(allV[0],1024)}\nread ans = {column(allT[1],1024)}\n'
    xs=[f'r{j}' if e else f'other(one,r{j})' for j,e in fixed]
    while len(xs)>1:xs[:2]=['change('+','.join(xs[:2])+')']
    src+='read exact = '+xs[0]+'\n'
    src+=f'read short = other({term(chosen["given"]>>1)},change({term(a)},{term(b)}))\n'
    src+='prove force(zero,0,other(exact,ans),0)\nprove force(zero,0,other(short,ans),"free")\n'
    native('OffBank',src)
    # Check all legal edges and pop successors, with denied offers retaining code.
    atlas=json.loads(read("evidence/atlas.json"))
    rs=atlas['rows'];axes=atlas['axes'];form=atlas['form']
    def key(z):
        g=z['g']
        return 16*z['c']+pack(sum((g>>i&1)*(row&axes[j]).bit_count() for i,row in enumerate(form))%2 for j in range(4))
    assert {key(r) for r in rs}==set(t)
    edges=denied=pops=0
    for r in rs:
        y=t[key(r)]
        for j,dst in enumerate(r['next']):
            move=(y>>(2+7*j))&127
            if dst<0:
                assert move==2*r['c']
                denied+=1
            else:
                z=rs[dst]
                assert move==2*z['c']+1 and z['g']==(r['g']^(axes[j] if j!=4 else 0))
                assert forced(key(z))==(t[key(z)]>>1&1)
                edges+=1
        if r['parent']>=0:
            z=rs[r['parent']]
            assert y>>37==1+2*r['last']+16*z['c']
            assert z['g']==(r['g']^(axes[r['last']] if r['last']!=4 else 0))
            assert forced(key(z))==(t[key(z)]>>1&1)
            pops+=1
        else:assert y>>37==0
    old=json.loads(read('generated/circuit.json'))
    seen=set()
    def walk(i):
        if i>=12 and i not in seen:
            seen.add(i)
            _,u,v=old['nodes'][i-12];walk(u);walk(v)
    walk(old['roots'][1])
    dump('first.json',dict(live=live,after=second,full=cube,trade=[keys[i] for i in idx],four=rows,
        fullConstraints=fixed,edges=edges,denied=denied,pops=pops,oldStandalone=sum(old['nodes'][i-12][0]=='change' for i in seen),
        invalidFailures=len(missed),firstFailure=missed[0]))
    print('First price timings (seconds)',dict(problem=t1-start,find=t2-t1,stops=t3-t2,verify=time.perf_counter()-t3))
if __name__=='__main__':run()
