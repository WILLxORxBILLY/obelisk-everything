"""Recompute principal tie closures and independently check the public-port reduction."""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter
from hashlib import sha256
import json, os, re, subprocess

def partitions(n, s=()):
    if len(s)==n:
        yield s
        return
    for k in range(max(s, default=-1)+2):
        yield from partitions(n,s+(k,))

def sample(n):
    # Symmetric pairs, with diagonal understood.
    X=range(n)
    atoms=list(combinations(X,2))
    A=[1<<i for i in range(len(atoms))]
    def edge(i,j):return 1<<atoms.index(tuple(sorted([i,j])))
    eqs=[sum(e for e,(i,j) in zip(A,atoms) if s[i]==s[j]) for s in partitions(n)]
    allD=range(1<<len(A))
    eqjoin={D: min((a for a in eqs if a&D==D),key=int.bit_count) for D in allD}
    triples=[(edge(i,j),edge(j,k),edge(i,k)) for i,j,k in permutations(X,3)]
    possible=list(product(A,repeat=3))
    systems=[tuple()]+[(r,) for r in possible]
    if n==3:systems+=list(combinations(possible,2))
    num=0
    counts=[0,0]
    for seed in eqs:
        for trial in systems:
            rules=trial+tuple(triples)
            def close(x):
                x|=seed
                while True:
                    y=x
                    for p,q,r in rules:
                        if x&p and x&q:x|=r
                    if y==x:return x
            C={u:close(u) for u in A}
            # Independently list all candidate equivalences.
            kernels=[E for E in eqs if E&seed==seed and all(not (E&p and E&q) or E&r for p,q,r in trial)]
            assert close(0)==min(kernels,key=int.bit_count)
            for d,displays in enumerate([eqs,allD]):
                uniform=True
                for D in displays:
                    num+=1
                    K=sum(e for e in A if C[e]&D==C[e])
                    ok=[E for E in kernels if E&D==E]
                    if not ok:
                        assert close(0)&~D
                        continue
                    greatest=any(all(F&E==F for F in ok) for E in ok)
                    assert greatest==(K in ok)
                    assert (len(ok)==1)==(K==close(0))
                    uniform &= greatest
                criterion=all(C[r] & ~(C[p]|C[q] if d else eqjoin[C[p]|C[q]]) == 0 for p,q,r in rules)
                assert criterion==uniform
                counts[d]+=int(uniform)
    return dict(nodes=n,theories=len(eqs)*len(systems),displays=num,allEquivalence=counts[0],allForbidden=counts[1])

def run(*cmd):
    return json.loads(subprocess.check_output([os.environ['B'],*cmd,'Turn.obl']))['payload']['result']

def circuit():
    out=run('emit','lattice')
    assert sha256(out['bristol'].encode()).hexdigest()==out['bristol_sha256']
    Path('Turn.bristol').write_text(out['bristol'])
    blocks=[]
    for blob in re.split(r'# --- NEXT_CIRCUIT_BLOCK j\d+ ---\n',out['bristol']):
        lines=[line for line in blob.splitlines() if line.strip()]
        n,w=map(int,lines[0].split())
        ni,no=[int(line.split()[1]) for line in lines[1:3]]
        assert n==len(lines)-3 and w==ni+n
        lut={}
        for args in product(range(2),repeat=ni):
            values=list(args)
            for gate in lines[3:]:
                *params,op=gate.split()
                k,l,*src,dst=map(int,params)
                assert k==len(src) and l==1 and dst==len(values)
                v=[values[a] for a in src]
                if op=='INV':z=1-v[0]
                elif op=='XOR':z=v[0]^v[1]
                elif op=='AND':z=v[0]&v[1]
                else:raise ValueError(op)
                values.append(z)
            lut[args]=tuple(values[-no:])
        blocks.append((blob.count('AND'),lut))
    costs=[x for x,_ in blocks]
    assert costs==[1,0,1,1,1,0]
    dec,first,p,q,r,last=[x for _,x in blocks]
    def update(c,d):
        i,j=c%2,c//2
        u,v=d%2,d//2
        z,t,l,h=first[i,j,u,v]
        f,m,g=last[p[z,u][0],q[t,v][0],r[l,h][0],u,v]
        return f+2*m,g
    actual=run('run')['values']
    for i in range(12):
        a,y=i%4,i//4
        c=actual['x'][i]+2*actual['y'][i]
        d=actual['u'][i]+2*actual['v'][i]
        assert c==a and d==3^y
        assert dec[c%2,c//2]==(int(c==3),)
        after,g=update(c,d)
        assert after==actual['f'][i]+2*actual['h'][i]
        assert after==(3 if a==y else y if a==3 else a)
        assert g==actual['g'][i]==int(c in (y,3))
        assert update(after,d)==(c,g)
    return update,dict(costs=costs,rows=12,sha256=out['bristol_sha256'])

def graph(n,update):
    vertices=range(n)
    states=range(n+1)
    edges=list(combinations(vertices,2))
    parts=list(partitions(n))
    spectrum=Counter()
    greatest=0
    blocks=0
    for mask in range(1<<len(edges)):
        E={e for j,e in enumerate(edges) if (mask>>j)&1}
        H=E|{(a,b) for b,a in E}
        # Original off-diagonal form, coordinates extended by a spare if needed.
        def B(x,y):return (x.bit_count()*y.bit_count()+(x&y).bit_count())%2
        def turn(u,x):return x^u if B(x,u) else x
        offered=[(a,y,turn((1<<y)^(1<<n),1<<a).bit_length()-1) for y in vertices for a in states
                 if a in (n,y) or (a,y) in H]
        safe=[]
        for s in parts:
            c=s+(n,)
            table={}
            ok=True
            for a,y,z in offered:
                if table.setdefault((c[a],y),c[z])!=c[z]:
                    ok=False
                    break
            assert ok==all(c[a]!=c[b] for a,b in E)
            if ok:safe.append(s)
        best=min(safe,key=max)
        chi=1+max(best)
        spectrum[chi]+=1
        K={e for e in edges if any(c[e[0]]==c[e[1]] for c in safe)}
        assert K==set(edges)-E
        comp=any(all(c[a]==c[b] for a,b in K) for c in safe)
        assert comp==all((a,b) in H or (b,c) in H for a,c in H for b in vertices)
        greatest+=int(comp)
        w=chi.bit_length()
        k=(chi-1).bit_length()
        top=(1<<w)-1
        codes=best+(top,)
        width=n+1+(n+1)%2
        def probe(j):
            bits=sum(((v>>j)&1)<<i for i,v in enumerate(codes))
            return bits^((1<<width)-1 if bits.bit_count()%2 else 0)
        def readN(v,n):return sum(B(probe(j),v)<<j for j in range(n))
        assert [readN(1<<a,w) for a in states]==list(codes)
        for a,y,z in offered:
            key=readN((1<<y)^(1<<n),k)|(top^((1<<k)-1))
            code=codes[a]
            selected=int(code==top)^int(code^key==top)
            assert code^(selected*key)==codes[z] and selected==int(a in (y,n))
        if chi>3:continue
        blocks+=1
        codes=best+(3,)
        l,h=probe(0),probe(1)
        def read(v):return B(l,v)+2*B(h,v)
        assert [read(1<<a) for a in states]==list(codes)
        for a,y,z in offered:
            command=read((1<<y)^(1<<n))
            after,g=update(codes[a],command)
            assert after==codes[z] and g==int(a in (y,n))
            assert update(after,command)==(codes[a],g)
    return dict(vertices=n,graphs=1<<len(edges),chromatic=dict(spectrum),greatest=greatest,compiled=blocks)

def gate_lower_bound():
    # Functions on 12 promised rows, columns packed as integers.
    inputs=[(x,y,u,v) for x,y,u,v in product(range(2),repeat=4) if u or v]
    def col(fn):return sum(int(fn(*row))<<i for i,row in enumerate(inputs))
    def span(V,f):return V|{v^f for v in V}
    V={0}
    for c in zip(*inputs):
        V=span(V,sum(x<<i for i,x in enumerate(c)))
    V=span(V,4095)
    assert len(V)==32
    def g(x,y,u,v):return 1^((1^x)&v)^((1^y)&u)
    f=col(lambda x,y,u,v:x^(u&g(x,y,u,v)))
    h=col(lambda x,y,u,v:y^(v&g(x,y,u,v)))
    W=span(span(V,f),h)
    assert len(W)==128
    possible={x&y for x in V for y in V}
    assert not ((W-V)&possible)
    return dict(affine=len(V),linearWithOutputs=len(W),products=len(possible),possibleFirstProducts=0)

update,gates=circuit()
data=dict(partial=[sample(n) for n in range(2,5)],graphs=[graph(n,update) for n in range(1,6)],
    gates=gates,lower=gate_lower_bound())
Path('data.json').write_text(json.dumps(data,indent=2)+'\n')
print('Principal tests',data['partial'])
print('Graph tests',data['graphs'])
print('Staged gate and lower bound tests',gates,data['lower'])
