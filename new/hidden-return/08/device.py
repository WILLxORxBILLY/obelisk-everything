"""One physical wait and one fully recurrent first vertex. Compile a four-date
halting run. The guarded table depends only on the program and fixed constants.
Witness assignments are carried alongside it and checked on every phase pair."""
import sys,math,struct,json,hashlib
from collections import Counter
from fractions import Fraction as F
from itertools import combinations,product
from pathlib import Path
sys.path[:0]=[str(Path('../06').resolve()),str(Path('../07').resolve())]
from clock import Clock,Pairs,mask,low,at,block,dup,half,measure,chunk,unit,den,P,N,delta_table,save
from recurrent import tables,G
assert P==4 and unit==36
# Work register a,b and elapsed e. Labels i (inc), t (test), d (drain), h (halt).
# l,c,d,e would be ambiguous, so prefix every control label with p.
def spec():
    R=[]
    def eq(L,RHS='',le=False):
        def parse(s):
            for k in s.split():
                a,*b=k.split('*')
                yield (int(a),b[0]) if b else (1,a)
        R.append((list(parse(L)),list(parse(RHS)),le))
    def gate(k,A,B):
        eq(A+' 5*'+k,B+' 5*one',True)
        eq(B+' 5*'+k,A+' 5*one',True)
    eq('pi pt pd ph','one')
    for pc,out,enter in [('pi','inc','reset'),('pt','zT more','inc'),('pd','zD stay','more stay'),('ph','reset','zT zD')]:
        eq(pc,out);eq('@'+pc,enter)
    for a in ['a','b','e']:gate('pi',a,'one')
    for b,inc,dec in [('inc',True,False),('zT',False,False),('more',False,True),
                      ('stay',False,False),('zD',False,False)]:
        gate(b,'2*@e','e')
        for v,r in [('a','2*'),('b','4*')]:
            gate(b,(r if inc else '')+'@'+v,(r if dec else '')+v)
    eq('c','pt pd');eq('z','zT zD');eq('J','inc')
    eq('J c','one',True);eq('z','c',True)
    for x in ('u','v'):eq(x,'J',True)
    for x,t in [('x','a'),('y','b')]:
        eq(x,'c',True);gate('pt',x,t)
    eq('@c z','c J');eq('@x 2*z','2*x u');eq('@y 4*z','4*y v')
    eq('2*x','y c',True);eq('2*x c','2*c z',True)
    ids=sorted({x.lstrip('@') for a,b,_ in R for _,x in a+b})
    for x in ids:
        if x!='one':eq(x,'one',True)
    assert max(sum(c for c,_ in side) for a,b,_ in R for side in (a,b))*4<=unit
    return ids,R

def assigned():
    ids,R=spec()
    vals=[]
    for i,(pc,edge,n,rem) in enumerate([('pi','inc',0,None),('pt','more',1,1),
                                         ('pd','zD',0,0),('ph','reset',0,None)]):
        q=dict.fromkeys(ids,F())
        for a in (pc,edge,'one'):q[a]=F(1)
        q['e']=F(1,2**i)
        q['a']=F(1,2**n);q['b']=q['a']**2
        if rem is not None:
            q['c']=1;q['z']=int(rem==0);q['x']=F(1,2**rem);q['y']=q['x']**2
        if pc=='pi':q.update(J=1,u=F(1,2),v=F(1,4))
        vals.append(q)
    for i in range(P):
        def val(side):return sum(c*vals[(i+x.startswith('@'))%P][x.lstrip('@')] for c,x in side)
        for a,b,le in R:assert val(a)<=val(b) and (le or val(a)==val(b)),(i,a,b)
    return vals,R

def add(C,x,y,p,lag):
    key=(x,lag,y)
    assert C.edges.setdefault(key,p)==p

def assemble():
    q,rows=assigned()
    C=Clock(0);C.rel=True
    I=C.ids
    C.named('M',dup(at(0,mask)))
    spare=C.bit(low(half))
    C.signs=[C.either(I['M'],s) for s in (spare,C.neg(spare))]
    for key in q[0]:C.named(key,dup(sum(at(i,measure(t[key])) for i,t in enumerate(q))))
    for p in range(3):add(C,p,p,1,'1')
    # Force the conditional unit with a covering disjoint partition.
    sofar=0
    for j in range(unit):
        if j:
            w=C.bit(dup(sum(at(i,low(den)<<(j*den)) for i in range(P))))
            C.same_mass(w,I['one'])
        else:w=I['one']
        C.disjoint(w,sofar);sofar=C.either(sofar,w)
    C.edge(sofar,1,1)
    C.edge(C.conj(I['M'],I['pi']),C.conj(I['M'],I['one']),1)
    def idx(x):
        if x.startswith('@') and x not in I:
            C.named(x,dup(sum(at(i,chunk(C.val(I[x[1:]]),(i+1)%P)) for i in range(P))))
            add(C,I[x],I[x[1:]],1,'1')
        return I[x]
    for a,b,le in rows:
        def side(r):return [idx(x) for n,x in r for _ in range(n)]
        C.row(side(a),side(b),le)
    for x in C.signs:
        for y in C.stars:add(C,x,y,F(1,2),'*')
    save('linear',dict(vals=q,rows=rows,names=I,unit=unit,grid=block,stars=len(C.stars)))
    return C

def oscillator():
    T=sorted(tables(P).items());n=len(T)
    O=Pairs(n*P)
    M=O.bit(low(n));assert M==3
    def val(j,d=0):
        return sum(1<<(p*n+i) for p in range(P) for i,(w,z) in enumerate(T)
                   if w[(p+d-1)%P]>>j&1)
    names=[O.bit(val(j)) for j in range(7)]
    for i,j in combinations(range(7),2):add(O,names[i],names[j],(1+G[i][j])/2,'')
    for j in (4,5,6):add(O,names[0],names[j],F(1,2),'*')
    for j in (1,2):
        a=O.bit(val(j,1))
        add(O,a,names[j],1,'1')
        O.edge(O.either(M,a),O.either(M,names[j+1]),1)
    d=math.lcm(*(z.denominator for w,z in T))
    W=[int(z*d) for w,z in T]
    assert sum(W)==d
    return O,W

def emit(C,W,dest):
    n=len(W);assert n%8==0 and n*P==C.D
    A=low(n)
    def read(x,i):
        if C.D==N:
            assert n==2*block
            return chunk(x,i)|(chunk(x,i+P)<<block)
        return (x>>(i*n))&A
    def phases(col):return tuple(tuple(read(x,i) for x in col) for i in range(P))
    pool={};idx=[]
    for col in C.col:
        for x in phases(col):idx.append(pool.setdefault(x,len(pool)))
    raw=list(pool)
    def chunks(b):
        while b:
            a=b&-b;yield a.bit_length()-1;b^=a
    uniform=min(W)==max(W)==1
    def weight(b):return b.bit_count() if uniform else sum(W[i] for i in chunks(b))
    total=sum(W);tests=0
    with dest.open('wb') as f:
        def ints(*nums):f.write(struct.pack('<'+'I'*len(nums),*nums))
        ints(n,P,len(pool),len(C.col),len(C.edges))
        f.write(struct.pack('<'+'Q'*n,*W))
        for c in pool:
            for x in c:f.write(x.to_bytes(n//8,'little'))
        ints(*idx)
        for (x,l,y),p in C.edges.items():
            p=F(p);ints(x,y,{'':0,'1':1,'*':2}[l],p.numerator,p.denominator)
            for i in range(P):
                for j in (range(P) if l=='*' else [(i+int(l or 0))%P]):
                    m=0
                    for t in range(P):
                        a,b=raw[idx[P*x+(i+t)%P]],raw[idx[P*y+(j+t)%P]]
                        m+=weight((a[0]&b[0])|(a[1]&b[1])|(a[2]&b[2]))
                    assert m*p.denominator==P*total*p.numerator,(x,l,y,p,i,j)
                    tests+=1
    return dict(patterns=len(pool),tests=tests,bytes=dest.stat().st_size,
        sha256=hashlib.sha256(dest.read_bytes()).hexdigest())

def merge(C,O):
    # Names 0,1,2 are the common palette and 3 the exact same mark.
    assert C.ids['M']==3
    def remap(i):return i if i<4 else i+len(C.col)-4
    E=C.edges.copy()
    for (x,l,y),v in O.edges.items():assert E.setdefault((remap(x),l,remap(y)),v)==v
    n=len(C.col)+len(O.col)-4
    for (x,l,y),v in E.items():
        if l=='*':
            for d in ('','1'):assert E.get((x,d,y),v)==v
    save('guard',dict(names=n,rows=[[x,l,y,str(p)] for (x,l,y),p in sorted(E.items())]))
    # Binary stream template. Count and digest exactly, without retaining millions of rows.
    count=0;codes=Counter();h=hashlib.sha256()
    def addrow(x,l,y,v):
        nonlocal count
        count+=1;codes[str(v)]+=1
        h.update(struct.pack('<IBIII',x,l,y,v.numerator,v.denominator))
    addrow(0,1,0,F(1))
    for a in range(n):
        for i in range(3):
            addrow(1+3*a+i,0,0,F(2,3))
            for j in range(i):addrow(1+3*a+i,0,1+3*a+j,F(1,3))
    for (x,l,y),v in sorted(E.items()):
        v=F(v);d={'':0,'1':1,'*':2}[l]
        diag=F(1,3)+2*v/3;off=F(1,3)+(1-v)/3
        for i,j in product(range(3),repeat=2):
            addrow(1+3*x+i,d,1+3*y+j,diag if i==j else off)
    return dict(ternary=n,agreement=Counter(k[1] or '0' for k in E),binary=3*n+1,
                binary_rows=count,codes=codes,binary_digest=h.hexdigest())

def main(root):
    delta_table()
    C=assemble();O,W=oscillator()
    print(len(C.col),len(C.edges),len(O.col),len(O.edges),flush=True)
    stats=merge(C,O)
    for name,c,w in [('control',C,[1]*(2*block)),('mark',O,W)]:
        stats[name]=emit(c,w,root/(name+'.bin'))
    stats.update(period=P,grid=block,words=len(W),points=P*block*2*6*2*len(W))
    save('device',stats)
    print('fully recurrent binary template:',stats['binary'],'names',stats['binary_rows'],'clauses',stats['points'],'product points')
if __name__=='__main__':main(Path(sys.argv[1]))
