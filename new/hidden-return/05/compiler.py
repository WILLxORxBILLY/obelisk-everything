"""Paired probe compiler for local linear constraints. All witnesses are exact.
A bitset records an event on the uniform grid. Triples partition it by palette color.
One permutation of the palette is chosen independently at the root only.
"""
from fractions import Fraction as F
from math import lcm
from itertools import permutations,product
import json
from pathlib import Path

def save(name,d):
    Path("data/"+name+".json").write_text(json.dumps(d,default=str,separators=(',',':'),sort_keys=True)+'\n')
def low(k):return (1<<k)-1
def first(S,k):
    assert 0<=k<=S.bit_count()
    if not k:return 0
    l,r=k,S.bit_length()
    while l<r:
        h=(l+r)//2
        if (S&low(h)).bit_count()<k:l=h+1
        else:r=h
    return S&low(l)
def delta_table():
    # A fixed pair (i,j) gives one uniform orbit. Each weight in units of 1/6.
    for i,j in product(range(3),repeat=2):
        pairs=[(p[i],p[j]) for p in permutations(range(3))]
        assert all(pairs.count((x,y))==(2*(i==j) if x==y else int(i!=j))
                   for x,y in product(range(3),repeat=2))
class Pairs:
    def __init__(self,D):
        self.D=D;self.U=low(D)
        self.col=[self.solid(j) for j in range(3)]
        self.edges={}
        for a,b in [(0,1),(0,2),(1,2)]:self.edge(a,b,0)
    def solid(self,j):return tuple(self.U if i==j else 0 for i in range(3))
    def node(self,c):
        assert sum(x.bit_count() for x in c)==self.D and c[0]|c[1]|c[2]==self.U
        self.col.append(c)
        return len(self.col)-1
    def edge(self,a,b,agree,letter='',other=None):
        # Store (first, optional advance, second, total equality probability).
        key=(a,letter,b)
        p=self.col[a];q=(other or self).col[b]
        m=sum((x&y).bit_count() for x,y in zip(p,q))
        assert m==agree*self.D,(key,agree,F(m,self.D))
        assert self.edges.setdefault(key,agree)==agree
    def bit(self,S):
        a=self.node((S^self.U,S,0));self.edge(a,2,0);return a
    def val(self,x):
        assert not self.col[x][2];return self.col[x][1]
    def pin(self,x,p):
        # Use a fresh copy to distinguish this request from all other edges.
        y=self.bit(self.val(x));self.edge(x,y,1);self.edge(0,y,1-p)
    def neg(self,x):
        y=self.bit(self.U^self.val(x));self.edge(x,y,0);return y
    def select(self,x,y,z):
        # Choose u,v completing the triangle on every grid column.
        a,b,c=map(self.val,(x,y,z));L=self.U
        assert not (c&~(a|b) | a&b&~c)
        # If x=y use u=other Boolean, v=2. If unequal give 2 to
        # the input equal to the remaining Boolean color.
        m=(a^c)&L
        u=self.node((c&~m,L&~c&~m,m))
        v=self.node((c&m,m&~c,L^m))
        for i,j in [(u,x),(v,y),(u,v),(u,z),(v,z)]:self.edge(i,j,0)
    def either(self,a,b):
        z=self.bit(self.val(a)|self.val(b))
        self.select(a,b,z);self.select(a,1,z);self.select(b,1,z)
        return z
    def disjoint(self,a,b):
        self.select(self.neg(a),self.neg(b),1)
    def same_mass(self,a,b):
        A,B=self.val(a),self.val(b)
        j=self.bit(first(self.U^(A|B),self.D//2-A.bit_count()))
        for x in (a,b):
            self.disjoint(x,j)
            self.pin(self.either(x,j),F(1,2))
    def side(self,terms,extra=0):
        off=0;u=0
        lengths=[self.val(x).bit_count() for x in terms]
        if extra:lengths.append(extra)
        for i,n in enumerate(lengths):
            a=self.bit(low(n)<<off);off+=n
            if i<len(terms):self.same_mass(a,terms[i])
            self.disjoint(a,u);u=self.either(a,u)
        assert off<=self.D//4
        return u
    def row(self,L,R,le):
        gap=sum(self.val(i).bit_count() for i in R)-sum(self.val(i).bit_count() for i in L)
        assert gap>=0 and (le or gap==0)
        # Allocate the slack node ALSO at zero. The menu cannot depend on the witness.
        if le:L=L+[self.bit(low(gap))]
        self.same_mass(self.side(L),self.side(R))
    def export(self):
        return [[a,w,b,str(p)] for (a,w,b),p in sorted(self.edges.items())]

# A row is sum(coeff * variable) = 0 (or <= 0). 1 denotes the unit,
# W/ and Q/ point at the corresponding successor.
def generate(kind,program,dim):
    pins={};vars_={'1'};rows=[]
    def row(*pairs,le=False):
        for c,x in pairs:
            if c:vars_.add(x.split('/')[-1])
        rows.append((pairs,le))
    def gate(b,*pairs):
        for s in (1,-1):
            row(*[(s*c,x) for c,x in pairs],(5,b),(-5,'1'),le=True)
    edges=[(i,j,t) for i,(_,_,dest) in enumerate(program) for t,j in enumerate(dest)]
    def branch(i,t):return 'b%d.%d'%(i,t)
    def ctrl(i):return 'p'+str(i)
    def xy(k):return ('x'+str(k),'y'+str(k))
    tracks=[('1',*xy(k)) for k in range(dim)]
    for i,(op,k,dest) in enumerate(program):
        if op=='test':tracks.append(tuple(s+str(i) for s in 'tuv'))
    for t,x,y in tracks:
        row((1,t),(-1,'Q/'+t))
        row((2,x),(-1,y),(-1,t),le=True)
        row((1,'Q/'+y),(-4,y),le=True)
        row((1,'Q/'+y),(-2,'Q/'+x),(-4,y),(4,x),le=True)
    if kind=='root':
        return ['p0','1'],{},[(((1,'p0'),(-1,'1')),False)],tracks
    if kind=='time':
        rows=[]
        row(*[(1,ctrl(i)) for i in range(len(program))],(-1,'1'))
        for k in range(dim):
            for v in xy(k):
                pins['a'+v]=v
                gate('p0',(1,v),(-1,'a'+v))
        for i,(op,k,dest) in enumerate(program):
            row((-1,ctrl(i)),*[(1,branch(i,t)) for t in range(len(dest))])
            row((-1,'W/'+ctrl(i)),*[(1,branch(a,t)) for a,j,t in edges if j==i])
            if op=='test':
                x,y=xy(k);z=branch(i,0)
                row((2,x),(1,branch(i,1)),(-2,'1'),le=True)
                for name,v in zip('tuv',('1',x,y)):
                    row((1,name+str(i)),(-1,v),(1,z))
            for t in range(len(dest)):
                if op=='halt':continue
                for j in range(dim):
                    inc=(j==dim-1 or (op=='inc' and k==j))
                    dec=(op=='test' and t==1 and k==j)
                    for v,r in zip(xy(j),(2,4)):
                        gate(branch(i,t),(r if inc else 1,'W/'+v),(-r if dec else -1,v))
    for v in sorted(vars_-{'1'}):row((1,v),(-1,'1'),le=True)
    return sorted(vars_),pins,rows,tracks

def code(n):return F(1,2**n),F(1,4**n)
def fixture():
    # Entry, increment, guarded decrement, halt. The last counter measures elapsed steps.
    program=[('jump',None,[1]),('inc',0,[2]),('test',0,[3,2]),('halt',None,[0])]
    trace=[(0,0),(1,0),(2,1),(2,0),(3,0)]
    spec={kind:generate(kind,program,2) for kind in ['root','time','aux']}
    names=sorted(set().union(*(s[0] for s in spec.values())))
    spec={k:(names,*s[1:]) for k,s in spec.items()}
    tr=spec['root'][3]
    coeff=max(sum(max(0,s*c) for c,x in row) for _,_,rows,_ in spec.values() for row,_ in rows for s in (1,-1))
    unit=4*coeff;D=unit*4**4
    position={};graphs={};sizes=[];ids={}
    for t,(pc,counter) in enumerate(trace):
        branch=(pc==2 and counter>0)
        lengths=[counter+1,t+1,counter+1 if pc!=2 or counter else 1]
        length=lcm(*lengths)
        for j in range(length):
            kind=('root' if t==0 else 'time') if j==0 else 'aux'
            names,pins,_,_=spec[kind]
            val=dict.fromkeys(names,F(0));val['1']=F(1)
            if not j:
                val['p'+str(pc)]=1
                val['b%d.%d'%(pc,int(branch))]=1
                for v in spec['time'][1]:val[v]=1
            for r,((u,x,y),L) in enumerate(zip(tr,lengths)):
                if r==2 and pc==2 and not counter:continue
                val[u]=1;val[x],val[y]=code(L-1-j%L)
            position[t,j]=(kind,val,length)
            ids[t,j]={x:i+3 for i,x in enumerate(names)}
    for (t,j),(kind,val,L) in position.items():
        G=Pairs(D)
        idx={}
        def named(x,value):
            n=F(value*D,unit)
            assert n.denominator==1 and 0<=n<=D//unit
            idx[x]=G.bit(low(int(n)))
        for v in names:named(v,val[v])
        assert idx==ids[t,j]
        G.pin(idx['1'],F(1,unit))
        dest={'Q':(t,(j+1)%L)}
        if not j:dest['W']=((t+1)%len(trace),0)
        # A time location also returns from a positive Q walk. Entry also
        # returns at a positive W time. Append rows, never recycle names.
        for layer in ['aux','time','root']:
            _,pins,rows,_=spec[layer]
            for x in pins:G.pin(idx[x],F(1,unit))
            if layer!='root':
                a='W' if layer=='time' else 'Q'
                target=dest[a]
                _,vals,_=position[target]
                H=Pairs(D)
                for i in sorted(vals):assert H.bit(low(int(F(vals[i]*D,unit))))==ids[target][i]
                for i in range(3):G.edge(i,i,1,a,H)
                for x in sorted({v for pairs,_ in rows for _,v in pairs if v.startswith(a+'/')}):
                    v=x[2:];named(x,vals[v]);G.edge(idx[x],ids[target][v],1,a,H)
            for terms,le in rows:
                left,right=([idx[v] for c,v in terms for _ in range(s*c)] for s in [1,-1])
                G.row(left,right,le)
            if layer==kind:break
        table=G.export()
        sizes.append([t,j,kind,len(G.col),len(table)])
        assert graphs.setdefault(kind,table)==table
    # Exhaust the product of public guard and physical location. Every Q loop,
    # time return and all script comparisons must share actual outputs.
    sets={k:set(map(tuple,table)) for k,table in graphs.items()}
    assert sets['aux']<sets['time']<sets['root']
    work=[(0,0,'root')]; reached=set()
    while work:
        t,j,g=work.pop()
        if (t,j,g) in reached:continue
        reached.add((t,j,g))
        kind,_,L=position[t,j]
        assert sets[g]<=sets[kind]
        work.append((t,(j+1)%L,'aux'))
        if g!='aux':
            assert j==0
            work.append(((t+1)%len(trace),0,'time'))
    assert len(reached)==len(position)+len(trace)+1
    print('simultaneous guard / location pairs',len(reached),'including time and auxiliary returns')
    save('guard',graphs)
    save('device',dict(reachable=sorted(reached),program=program,trace=trace,locations=sizes,grid=D,unit=unit,
                       seeds=6*D,physical=6*D*len(position),rowCounts={k:len(s[2]) for k,s in spec.items()}))
    print('guard: %d locations, %d ordered pair tests, %d uniform grid points'%(len(position),sum(r[-1] for r in sizes),D))
if __name__=='__main__':
    delta_table()
    fixture()
