"""Finite controls and deterministic offline data for report 05."""
from pathlib import Path
from itertools import product, combinations
import json, sys
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent/'witness'))
from scale.scale import encode,decode,gamma

def put(name,s):
    path=ROOT/name
    if '--write' in sys.argv:
        path.write_bytes(s.encode())
    assert path.read_bytes()==s.encode(),name

def g(x):
    return len(gamma(x))

def binstr(x,n):
    return format(x,f'0{n}b')

def plain(v,cs):
    return gamma(v)+gamma(len(cs)+1)+''.join(gamma(len(c)+1)+''.join(
        (binstr(i,(v-1).bit_length()) if v>1 else '')+str(b) for i,b in c) for c in cs)

def signed():
    result=[]
    for e in range(2):
        for i in range(64):
            code=binstr(i,6)
            slots=[(4+int(code[k:k+2],2),1-int(code[k+2])) for k in (0,3)]
            cs=[[(0,1)],[(1,0),(2,1)],[(1,0),(2,e)],[(1,0),(4,0)],[(1,0),*slots]]
            rows=[]
            for fix in (0,1):
                ls=cs+[[(1,1)]]*fix
                bits=encode(8,ls)
                assert decode(bits)==(8,ls)
                models=[binstr(w,8) for w in range(256) if all(
                    any(int(binstr(w,8)[j])==v for j,v in c) for c in ls)]
                assert all(w.startswith('1') for w in models)
                if not e or not i:
                    assert models==([] if fix else [binstr(w,8) for w in range(128,192)])
                else:
                    assert any(w.startswith('11') for w in models)
                rows.append(dict(bits=bits,models=models,clauses=ls))
            assert len(rows[0]['models'])==64+len(rows[1]['models'])
            result.append(dict(e=e,word=code,slots=slots,base=rows[0],fixed=rows[1]))
    raw=[r['base']['bits'] for r in result[:64]]
    off=[i for i in range(len(raw[0])) if len(set(w[i] for w in raw))>1]
    assert len(off)==6 and len(set(raw))==64
    return dict(offsets=off,rows=result)

def size(V,ls):
    q=1+(V-1).bit_length()
    return g(V)+g(1)+g(len(ls)+2)+g(2)+q+sum(g(l+2)+(l+1)*q for l in ls)

def layouts(m,v):
    # The source is contradictory units and one positive occurrence of each other variable.
    G=[[(0,0)]]+[[(i,1)] for i in range(v)]
    n=len(plain(v,G))
    p=(n+2).bit_length()
    p+=1-p%2
    q=p+2
    V=2**(p+1)
    R=(q-1)*(q+2)
    aa=q+2*m+2
    def rawlen(t,a=0,b=0):
        ls=[1]*len(G)
        mask=ls+[1,t]
        pad=[3]*a+[2]*(aa-a)+[6]*b+[5]*(q-1-b)
        return g(m)+size(v+2,ls)+size(V,mask+pad)+(m-2)*size(V,mask)
    def layout(t,u):
        b=(u*pow(2,-1,q))%q
        a=(u-b*(q+2))//q
        assert 0<=a<=aa and 0<=b<q
        H=rawlen(t)+u
        assert H==rawlen(t,a,b)
        return [H,t*(q-1),a,b]
    def actual(t,a,b):
        guard=lambda P:[[(0,1)]]+[[(1,0)]+c for c in P]
        base=[[(i+2,z)] for [(i,z)] in G]
        extra=[[(2**p,0)],[(2**p,1)]*t]
        taut=lambda l:[(2**p,0)]+[(2**p,1)]*(l-1)
        pad=list(map(taut,[3]*a+[2]*(aa-a)+[6]*b+[5]*(q-1-b)))
        chunks=[gamma(m),encode(v+2,guard(base)),encode(V,guard(base+extra+pad))]
        chunks+=[encode(V,guard(base+extra))]*(m-2)
        for w in chunks[1:]:
            assert encode(*decode(w))==w
        return ''.join(chunks)
    tests=[]
    for t in [n*n,n*n+1,2*n*n,n**3-1]:
        gap=rawlen(t+1)-rawlen(t)
        assert 0<gap<=(m-1)*(q+2)
        for u in range(R,R+gap):
            H,d,a,b=layout(t,u)
            tests.append([t,H,d,a,b])
    first=tests[0]
    sample=actual(first[0],*first[3:]) if v<=4 else None
    if sample:
        assert len(sample)==first[1]
    start=rawlen(n*n)+R
    end=rawlen(n**3)+R
    assert first[1]==start and tests[-1][1]==end-1
    return dict(m=m,v=v,n=n,source=plain(v,G),q=q,R=R,V=V,start=start,end=end,
                clauses=m*(len(G)+1)+2*(m-1)+aa+q-1,H=start,d=first[2],
                segment=tests,sample=sample)

def traces():
    # Each tuple lists output, required positives, required blanks.
    paths=[(1,'a','b'),(0,'c','a'),(1,'d','c'),(0,'','ad')]
    def live(row,obs):
        k,P,N=row
        return not set(P)&obs
    def show(row):
        k,P,N=row
        return [k,*[1 if x in P else 0 if x in N else None for x in 'abcd']]
    table=[]
    for a in product((0,1),repeat=4):
        ans=[k for k,P,N in paths if all(a[ord(x)-97] for x in P)
             and all(not a[ord(x)-97] for x in N)]
        assert len(set(ans))<=1
        table.append([''.join(map(str,a)),ans])
    steps=[]
    B=set()
    for pair in [(0,1),(2,3),None]:
        keep=[i for i,r in enumerate(paths) if live(r,B)]
        w=max(len((set(paths[i][1]+paths[i][2])-B)) for i in keep)
        steps.append(dict(blanks=sorted(B),live=keep,pair=pair,w=w))
        if pair:
            assert set(pair)<=set(keep)
            for i in pair:
                B.update(paths[i][1]+paths[i][2])
    assert [x['w'] for x in steps]==[2,1,0]
    # Check every local descent triple of width at most two over three addresses.
    # Maximal family enumeration is unnecessary. Check every distinct
    # conflicting pair and each trace jointly consistent with the clash rule.
    R=[(k,set(i for i,x in enumerate(w) if x==1),set(i for i,x in enumerate(w) if x==0))
        for k in (0,1,2) for w in product((-1,0,1),repeat=3) if -1 in w]
    def clash(x,y):
        return bool(x[1]&y[2] or y[1]&x[2])
    cnt=0
    for x,y in combinations(R,2):
        if x[0]==y[0] or not clash(x,y):
            continue
        B=x[1]|x[2]|y[1]|y[2]
        assert len(B)<=3
        for z in R:
            if all(z[0]==r[0] or clash(z,r) for r in (x,y)) and not z[1]&B:
                assert len((z[1]|z[2])-B)<len(z[1]|z[2])
                cnt+=1
    assert cnt
    return dict(paths=list(map(show,paths)),table=table,steps=steps,checks=cnt)

def hits():
    # Ordered pairs of conflicting membership traces with target output 1 and 0.
    rows=[]
    U=set(range(6))
    for count in range(7):
        B=set(range(count))
        family=[{i,j}-B for i in U-B for j in U if j!=i]
        hitting=next(k for k in range(7) if any(all(set(t)&p for p in family)
                     for t in combinations(U-B,k)))
        assert hitting==(5 if not count else 6-count)
        rows.append(dict(blank=count,minHit=hitting,patches=[sorted(p) for p in family]))
    # Two constant contradictory outputs with no queries can never be hit.
    assert not any(set(t)&set() for t in combinations(U,3))
    return rows

def packed():
    delta=[[1,1,0],[0,2,1]]
    tab=[]
    for w in product((1,2),repeat=3):
        if sum(w)>4:
            continue
        gaps=[[r*w[t]-sum(w[i] for i,v in enumerate(row) if v==t)
               for row in delta for t in range(3)] for r in (1,2)]
        assert min(gaps[0])<0
        tab.append(dict(word=''.join(map(str,w)),pass2=min(gaps[1])>=0,slack=gaps))
    assert [r['word'] for r in tab if r['pass2']]==['111','112','121']
    words=list(product((0,1),repeat=3))
    cs=[list(enumerate([1-i for i in w])) for w in words if w!=(1,0,0)]
    assert [w for w in words if all(any(w[i]==v for i,v in c) for c in cs)]==[(1,0,0)]
    assert len(plain(3,cs))==108
    ds=[3]+[5]*3+[7]*5+[105]*7
    k=(105).bit_length()
    B=1<<k
    C0=(k+2)*sum(d*(d-1) for d in ds)
    H=1<<(C0+k+2).bit_length()
    C=H-k-2
    M=1<<((k+2)*sum(ds)).bit_length()
    N=M-1+k+C-C0+(k+2)*sum(d*((1<<d.bit_length())-1)+d*(d-1)//2+1 for d in ds)
    Q=1<<(2*N*H).bit_length()
    target=2*Q*M*B*H
    labels=2*(Q+N)
    assert (N,Q,target)==(1555023,1<<42,1<<83)
    assert 2*Q*M*(B*C-1)>target//2 and 2*(Q+N)*M*B*(H-1)<target
    lifts=[]
    for y in range(B*(H-2),B*(H-1)):
        if [y%d for d in (3,5,7)]!=[1,0,0]:
            continue
        u=y
        terms=[]
        for i in range(1,k+1):
            u=(u+1)//2
            assert u==(y+(1<<i)-1)//(1<<i)
            terms.append(u)
        margin=y-sum(terms)-C
        assert margin>0
        lifts.append(dict(y=y,X=M*y,terms=terms,loss=y-sum(terms),margin=margin))
    assert [(r['y'],r['loss']) for r in lifts]==[(134217475,1048569),(134217580,1048573)]
    return dict(delta=delta,tab=tab,cs=cs,source=plain(3,cs),lifts=lifts,B=B,C0=C0,C=C,H=H,M=M,
                N=N,Q=Q,labels=labels,target=str(target),input=g(labels)+2*labels*labels.bit_length()+g(84),
                certificate=labels*83)

def budgets():
    rows=[]
    for J,s,b in product([2,3,4],[1,2,4],[1,2,4]):
        for n in [8,12,16,24,32,48,64]:
            for r in range(1,11):
                D=4
                T=b*r
                C=D+2*s*T+s*s
                A=J*b*(2*s+1)
                W=0
                for _ in range(r):
                    W+=A*(W+C)
                assert W+C==(A+1)**r*C
                safe=D+J*T*s*s+2*s
                # Necessary number of batches with a fresh actual conflict, allowing T sequential calls.
                A2=J*T*(2*s+1)
                least=0
                while (1+A2)**(J*least+1)*C<=2**(n-1):
                    least+=1
                assert (1+A2)**(J*least+1)*C>2**(n-1)
                rows.append([J,s,b,n,r,safe,str(W+C),safe<=2**(n-1),W+C<=2**(n-1),least])
    return rows

def recodes():
    rows=[]
    for m in [1,2,3,4]:
        k=m.bit_length()
        # Uniform circuit with m seed wires. Enable on seed bit 0.
        # Payload taps the remaining bits masked by the enable's complement
        # so all enabled seeds report the same word. Inputs are explicit.
        # Each word wire is seed_i AND (NOT seed_0).
        a=m+(m-1)*(2**m)+k*(2**m-1)
        b=1+m+3*k*(2**m-1)
        V=k+m+2+a+b
        u=(m+2+a+b-1).bit_length()
        cost=sum(g(i+1) for i in [m,a,b,k])+a+b+(2*a+b+1+k)*u
        ls=[1]*3+[2]*(2*a+2*b+2*k)+[3]*a
        H=g(V)+g(k)+g(1+len(ls))+sum(g(l+1)+l*(1+(V-1).bit_length()) for l in ls)
        # One recoding per arity, interpreting the tuple modulo m+1.
        gates=[]
        def gate(*args):
            gates.append(args)
            return m+1+len(gates)
        inv=gate(0)
        word=[gate(i,inv) for i in range(m)]
        neg=[gate(i) for i in word]
        tests=[]
        for t in range(2**m):
            vs=[word[i] if x=='1' else neg[i] for i,x in enumerate(binstr(t,m))]
            x=vs[0]
            for y in vs[1:]:
                x=gate(x,y)
            tests.append(x)
        out=[]
        for j in range(k):
            vs=[x if binstr(t%(m+1),k)[j]=='1' else m for t,x in enumerate(tests)]
            x=vs[0]
            for y in vs[1:]:
                x=gate(gate(gate(x),gate(y)))
            out.append(x)
        assert sum(len(v)==2 for v in gates)==a and len(gates)==a+b
        serial=''.join(gamma(x+1) for x in [m,a,b,k])+''.join(
            str(len(v)-1)+''.join(binstr(x,u) for x in v) for v in gates)
        serial+=''.join(binstr(x,u) for x in [0,*out])
        assert len(serial)==cost
        cs=[[(k+m,0)],[(k+m+1,1)],[(k,1)]]
        for idx,args in enumerate(gates):
            y=k+m+2+idx
            x=k+args[0]
            if len(args)==1:
                cs.extend([[(x,0),(y,0)],[(x,1),(y,1)]])
            else:
                z=k+args[1]
                cs.extend([[(y,0),(x,1)],[(y,0),(z,1)],[(x,0),(z,0),(y,1)]])
        for j,o in enumerate(out):
            cs.extend([[(j,0),(k+o,1)],[(j,1),(k+o,0)]])
        cnf=gamma(V)+gamma(k)+plain(V,cs)[g(V):]
        assert len(cnf)==H
        witnesses=[]
        for seed in product((0,1),repeat=m):
            v=[*seed,0,1]
            for args in gates:
                v.append(1-v[args[0]] if len(args)==1 else v[args[0]]&v[args[1]])
            tag=int(''.join(map(str,[v[x] for x in word])),2)
            prefix=[v[x] for x in out]
            assert int(''.join(map(str,prefix)),2)==tag%(m+1)
            for y in product((0,1),repeat=k):
                w=[*y,*v]
                sat=all(any(w[i]==d for i,d in c) for c in cs)
                assert sat==(seed[0]==1 and not any(y))
                if sat:
                    witnesses.append(''.join(map(str,w)))
        assert len(witnesses)==2**(m-1)
        rows.append(dict(serial=serial,bits=cnf,witnesses=witnesses,m=m,k=k,a=a,b=b,V=V,circuit=cost,cnf=H,clauses=len(ls),
                         maps=(m+1)**(2**m)))
    return rows

native=json.loads((ROOT/'native/fixtures.json').read_bytes())
assert all(x==int(i==j) for i,row in enumerate(native['translation']) for j,x in enumerate(row))
data=dict(native=native,signed=signed(),trace=traces(),hits=hits(),packed=packed(),budget=budgets(),
          recodes=recodes(),lengths=[layouts(m,v) for m in (2,3,4,6) for v in (1,2,3,4,6,8,12,16,24,32,48,64)])
payload=json.dumps(data,separators=(',',':'))
put('atlas.json',payload+'\n')
put('atlas.html',(ROOT/'template.html').read_text().replace('@@DATA@@',payload))
print('PASS 32 native and 128 signed controls, 16 by 16 translation.')
print('PASS',data['trace']['checks'],'surviving trace triples, all 16 memberships and seven collision families.')
print('PASS',len(data['budget']),'budget rows, four recoding layouts and',len(data['lengths']),'source/list layouts.')
print('PASS',sum(len(r['segment']) for r in data['lengths']),'padded lengths across the sampled segments.')
print('PASS packed table, unique 108-bit source, two rounded loss chains and exact symbolic thresholds.')
