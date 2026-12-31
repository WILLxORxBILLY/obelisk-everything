"""ResponseCut. Ordered graph compiler and exact witnesses, no optimizers or oracle."""
from pathlib import Path
from itertools import product, permutations
from math import comb
from hashlib import sha256
import sys, json, gzip
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parents[1]/'lift'))
from order import mult
sys.path.insert(0,str(root))
from solver import path,exhaustive

def enc(n):return '0'*(n.bit_length()-1)+bin(n)[2:]
def gl(n):return 2*n.bit_length()-1

def graphsize(v,c,n,lock):
    a,b=5+2*v+13*c,6+3*v+24*c+int(lock)
    return a,b,gl(a)+gl(b+1)+gl(n)+(n+2*b)*(a-1).bit_length()

def lit(l):return 5+2*(abs(l)-1)+int(l<0)

# The SwitchSAT clause layout from Chain.lean, with one-based signed literals.
def edges(v,F,lock):
    E=[(0,1),(1,2),(0,2),(3,2),(4,2),(3,4)]
    for j in range(v):
        x=5+2*j
        E.extend([(x,2),(x+1,2),(x,x+1)])
    base=5+2*v
    for a,b,c in F:
        for j in [base,base+2]:E.extend([(j,2),(j+1,2),(j,j+1)])
        for x,y,z in [(4,lit(a),base),(base+1,lit(b),base+2),(base+3,lit(c),0)]:
            j=base+4 if x==4 else base+7 if x==base+1 else base+10
            E.extend([(j,j+1),(j+1,j+2),(j,j+2),(j,x),(j+1,y),(j+2,z)])
        base+=13
    if lock:E.append((3,0))
    return E

def stream(v,F,ports,lock):
    V,m,B=graphsize(v,len(F),len(ports),lock)
    E=edges(v,F,lock)
    w=(V-1).bit_length()
    out=enc(V)+enc(m+1)+enc(len(ports))
    out+=''.join(format(x,f'0{w}b') for x in ports)
    out+=''.join(format(x,f'0{w}b') for e in E for x in e)
    assert len(E)==m and len(out)==B
    return out

def parse(s):
    i=0
    def get(w):
        nonlocal i
        i+=w
        return int(s[i-w:i],2)
    def pos():
        z=0
        while get(1)==0:z+=1
        return (1<<z)+get(z) if z else 1
    V,m,n=pos(),pos()-1,pos()
    w=(V-1).bit_length()
    ports=[get(w) for _ in range(n)]
    E=[(get(w),get(w)) for _ in range(m)]
    assert i==len(s) and all(x<V for e in E for x in e) and max(ports)<V
    return V,ports,E

# Exactly one NAE solution is needed per local triangle.
tri={a:next((p for p in permutations(range(3)) if all(i!=j for i,j in zip(a,p))),None)
     for a in product(range(2),repeat=3)}
def gadget(a,b,c,s):
    for u,v in product(range(2),repeat=2):
        t=[tri[1-s,a,u],tri[1-u,b,v],tri[1-v,c,0]]
        if all(t):return [u,1-u,v,1-v,*t[0],*t[1],*t[2]]
    return None

def witness(F,assignment,s):
    y=[0,1,2,s,1-s]
    for x in assignment:y.extend((x,1-x))
    for a,b,c in F:
        w=gadget(y[lit(a)],y[lit(b)],y[lit(c)],s)
        if w is None:return None
        y.extend(w)
    return y

def switches():
    assert all(bool(gadget(a,b,c,s))==bool(a or b or c or not s)
               for a,b,c,s in product(range(2),repeat=4))
    out=[]
    for v,F in [(1,[]),(1,[(1,1,1)]),(1,[(1,1,1),(-1,-1,-1)]),
                (3,[(1,2,3),(-1,-2,-3)]),
                (3,list(product([1,-1],[2,-2],[3,-3])))]:
        s=stream(v,F,[0,3],False)
        V,ports,E=parse(s)
        pat=[[0]*3 for _ in range(3)]
        for a in product(range(2),repeat=v):
            truth=all(any(a[abs(l)-1]==(l>0) for l in C) for C in F)
            for b in range(2):
                w=witness(F,a,b)
                assert bool(w)==(not b or truth)
                if w is None:continue
                assert len(w)==V and all(w[i]!=w[j] for i,j in E)
                for p in permutations(range(3)):pat[p[w[0]]][p[w[3]]]=1
        sat=pat[0][1]
        assert pat==[[int(i==j or sat) for j in range(3)] for i in range(3)]
        out.append(dict(v=v,c=len(F),n=V,e=len(E),bits=len(s),pattern=pat,rank=1 if sat else 3,
                        baseline=witness(F,[0]*v,0),formula=F,raw=s))
    return out

# Select an invertible second basis by conditional expectation.
def rank(rows):
    piv={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j not in piv:
                piv[j]=x
                break
            x^=piv[j]
    return len(piv)

def dot(x,y):return (x&y).bit_count()&1

def second(k):
    q=1<<k
    def score(cols):
        remaining=k-len(cols)
        if not remaining:
            return sum(x.bit_count()+sum(dot(x,c) for c in cols)<=k//8 for x in range(1,q))
        m=1<<remaining
        total=0
        for x in range(1,q):
            w=sum(dot(x,c) for c in cols)
            hi=k//8-x.bit_count()-w
            if hi<0:continue
            n=sum(comb(remaining,j) for j in range(min(remaining,hi)+1))
            total+=(n*(m-1) if w else (n-1)*m)
        return total   # common denominator m(m-1)
    b=[]
    for i in range(k):
        c=min((score(b+[x]),x) for x in range(1,q) if rank(b+[x])>i)[1]
        b.append(c)
    assert score(b)==0
    return b

def columns(k):
    q=1<<k
    B=second(k)
    cols=[]
    for t in range(q):
        z=[0]*k
        a=1
        for j in range(q//2):
            for i in range(k):
                val=mult(k,a,1<<i)
                for r in range(k):
                    if val>>r&1:z[r]|=1<<(j*k+i)
            a=mult(k,a,t)
        cols.extend(z)
        for m in B:
            v=0
            for i,w in enumerate(z):
                if m>>i&1:v^=w
            cols.append(v)
    assert rank(cols)==k*q//2
    return B,cols

def xor(x,y,z):return [(x,y,-z),(x,-y,z),(-x,y,z),(-x,-y,-z)]

def hard_graph(D,cols,baseline):
    z=D+1
    F=[(-z,-z,-z)]
    assignment=[baseline>>i&1 for i in range(D)]+[0]
    ports=[0,1]
    for col in cols:
        a=z
        for i in range(D):
            b=(1+i) if col>>i&1 else z
            j=len(assignment)+1
            assignment.append(assignment[a-1]^assignment[b-1])
            F.extend(xor(a,b,j))
            a=j
        ports.append(lit(a))
    v=len(assignment)
    s=stream(v,F,ports,True)
    w=witness(F,assignment,1)
    return s,w

def recover(s):
    # Variable and clause counts recovered by the two size equations.
    V,ports,E=parse(s)
    assert E[-1]==(3,0)
    c,r=divmod(2*(len(E)-7)-3*(V-5),9)
    assert r==0 and c>=1
    v,r=divmod(V-5-13*c,2)
    assert r==0 and v>0
    def sign(x):
        i=(x-5)//2+1
        assert 1<=i<=v
        return -i if (x-5)%2 else i
    clauses=[tuple(sign(E[6+3*v+24*i+j][1]) for j in [10,16,22]) for i in range(c)]
    z=-clauses[0][0]
    assert clauses[0]==(-z,-z,-z) and z>1 and 4*(v-z)+1==c
    assert E==edges(v,clauses,True)
    masks=[0]+[1<<i for i in range(z-1)]+[0]
    for i in range(v-z):
        j=1+4*i
        a,b,c=clauses[j]
        assert -c==len(masks) and 0<a<-c and 0<b<-c and xor(a,b,-c)==clauses[j:j+4]
        masks.append(masks[a]^masks[b])
    assert ports[:2]==[0,1] and len(set(ports))==len(ports)
    assert all(sign(x)>0 for x in ports[2:])
    return [masks[sign(x)] for x in ports[2:]]

def measure(A,perm,label):
    A=[A[i] for i in perm]
    n=len(A)
    D=rank(A)
    rows=[]
    for i in range(n+1):
        a,b=rank(A[:i]),rank(A[i:])
        l=a+b-D
        rows.append(dict(depth=i,rank=1<<l,width=(1<<l)+int(a<i),left=a,right=b))
    return dict(order=label,n=n,rows=rows)

def put(path,s):
    path=root/path
    if '--write' in sys.argv:path.write_bytes(gzip.compress(s.encode(),compresslevel=2,mtime=0))
    assert gzip.decompress(path.read_bytes()).decode()==s
    return sha256(s.encode()).hexdigest()

def verify():
    cases=switches()
    print('Switch rank and exact bit lengths',[(c['rank'],c['bits']) for c in cases])
    hard=[]
    widths=[]
    for k in [4,8,16,32,64]:
        q=1<<k
        N,D=2*k*q,k*q//2
        cut=N//32
        v,c=D+1+N*D,4*N*D+1
        V,e,B=graphsize(v,c,N+2,True)
        h=dict(k=k,q=q,N=N,cut=cut,logRank=N//128,dimension=D,free=D,
               vars=v,clauses=c,vertices=V,edges=e,bits=B,actual=k==4)
        if k<=8:
            sec,cols=columns(k)
            h['second']=sec
            h['minDistanceInner']=min(x.bit_count()+sum(dot(x,c) for c in sec) for x in range(1,q))
            assert h['minDistanceInner']>k//8
            for t in [cols,cols[::2]+cols[1::2],list(reversed(cols))]:
                assert rank(t[cut:])==D and rank(t[:cut])>=N//128
            print('Code k,N,dimension,logRank,second basis',k,N,D,N//128,sec)
        if k==4:
            for label,key in [('natural',lambda i:i),('first basis',lambda i:i//k%2),
                              ('interleave',lambda i:i%(2*k))]:
                widths.append(measure(cols,sorted(range(N),key=key),label))
            s,w=hard_graph(D,cols,0x6135)
            assert len(s)==B and recover(s)==cols
            n,ports,E=parse(s)
            assert n==V and len(E)==e and len(w)==n and all(w[u]!=w[v] for u,v in E)
            assert [w[i] for i in ports[2:]]==[dot(0x6135,m) for m in cols]
            h['paths'],target=path(recover(s),D,[w[i] for i in ports])
            assert target==[0,1,0x6135]
            ext=[w[i] for i in ports]
            h['sample']=ext
            assert h['paths'][0]['parent']==6*(1<<D)
            print('All partial ternary constraints on 6-port code',exhaustive())
            bad=w.copy()
            bad[3]=0
            assert any(bad[i]==bad[j] for i,j in E)
            h.update(graphSHA=put('response.raw.gz',s),modelSHA=put('response.model.gz',''.join(map(str,w))))
            print('Materialized vertices, edges, bits',V,e,B)
        hard.append(h)
    small=[]
    for u in range(1,9):
        A=[1<<i for i in range(u)]*2
        assert measure(A,list(range(2*u)),'separated')['rows'][u]['rank']==2**u
        small.append(dict(pairs=u,grouped=2**u,interleaved=2))
    orbit=[dict(n=i,bits=(3**i+3)//6) for i in range(1,21)]
    print('PASS affine extraction, signed clause parse, graph model and negative control')
    return dict(switch=cases,orbit=orbit,hard=hard,widths=widths,small=small)

if __name__=='__main__':
    s=json.dumps(verify(),separators=(',',':'))+'\n'
    p=root/'graph.json'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s
