"""Single wait, three colors. Reuse the archived Boolean primitives and row generator.
A packed bit represents one initial atom before the final six relabellings.
The sixfold symmetry is checked by delta_table. No random simulation."""
from pathlib import Path
from fractions import Fraction as F
from collections import Counter
from itertools import product
import sys,json,hashlib
sys.path.insert(0,str(Path('../05').resolve()))
from compiler import Pairs,generate,first,low,delta_table,code,save

# Entry increments the work counter. The first test decrements, the next takes zero.
program=[('inc',0,[1]),('test',0,[2,1]),('halt',None,[0])]
trace=[(0,0),(1,1),(1,0),(2,0)]
P=len(trace)
spec={g:generate(g,program,2) for g in ('time','aux','root')}
unit=36;den=64;block=unit*den;half=P*block;N=2*half
mask=low(block)
def dup(x):return x|(x<<half)
def at(i,x):return x<<(block*i)
def chunk(x,i):return (x>>(i*block))&mask
def measure(q):
    f=F(q)*den
    assert f.denominator==1
    return low(int(f))

class Clock(Pairs):
    def __init__(self,t):
        super().__init__(N)
        self.t=t;self.rel=False;self.stars=[];self.ids={}
    def bits(self,S):
        return [chunk(S,i).bit_count() for i in range(P)]
    def conditional(self,x):
        # H is tested against two first probes with all nonnegative offsets.
        assert self.val(x)==dup(self.val(x)&low(half))
        assert self.bits(self.val(x))==[block//2]*P
        self.stars.append(x)
    def same_mass(self,a,b):
        if not self.rel:return super().same_mass(a,b)
        A,B=self.val(a),self.val(b)
        J=0
        for i,n in enumerate(self.bits(A)):
            J|=at(i,first(mask^chunk(A|B,i),block//2-n))
        j=self.bit(dup(J))
        for x in (a,b):
            self.disjoint(x,j)
            self.conditional(self.either(x,j))
    def side(self,terms,extra=0):
        if not self.rel:return super().side(terms,extra)
        u=0;off=[0]*P
        for g in terms:
            w=0
            for i,n in enumerate(self.bits(self.val(g))):
                w|=at(i,low(n)<<off[i]);off[i]+=n
            a=self.bit(dup(w))
            self.same_mass(a,g);self.disjoint(a,u);u=self.either(a,u)
        assert max(off)<=block//4
        return u
    def row(self,L,R,le):
        if not self.rel:return super().row(L,R,le)
        slack=0
        for i in range(P):
            size=lambda a:chunk(self.val(a),i).bit_count()
            diff=sum(map(size,R))-sum(map(size,L))
            assert diff>=0 and (le or diff==0)
            slack|=at(i,low(diff))
        if le:L=L+[self.bit(dup(slack))]
        self.same_mass(self.side(L),self.side(R))
    def conj(self,a,b):
        return self.neg(self.either(self.neg(a),self.neg(b)))
    def named(self,x,S):
        assert x not in self.ids
        self.ids[x]=self.bit(S)
    def prepare(self):
        i=self.t
        self.named('M',dup(at(i,mask)))
        self.named('X',dup(sum(at(r,mask) for r in range(P) if 0<i<=(r or P-1))))
        A=self.ids
        Z=self.bit(low(half))
        self.signs=[self.either(A['M'],q) for q in (Z,self.neg(Z))]
        # Common base variables, in the same order at every phase.
        names,pins,rows,tracks=spec['time']
        pc,c=trace[i]
        values=dict.fromkeys(names,0)
        for key in ['1','p'+str(pc),'b%d.%d'%(pc,int(pc==1 and c>0)),*pins]:
            values[key]=1
        for k,n in enumerate((c,i)):
            values['x'+str(k)],values['y'+str(k)]=code(n)
        if not (pc==1 and c==0):
            values['t1']=1
            values['u1'],values['v1']=code(c)
        for key,q in values.items():
            self.named(key,dup(at(i,measure(q))))
            self.disjoint(A[key],self.neg(A['M']))
        names,_,_,_=spec['aux']
        aux=dict.fromkeys(names,0)
        for r,(pc,c) in enumerate(trace):
            j=(i-r)%P
            for k,(h,x,y) in enumerate(tracks):
                if k==2 and pc==1 and c==0:continue
                v=[c,r,c][k]
                for key,z in zip((h,x,y),(1,*code(max(0,v-j)))):
                    aux[key]|=at(r,measure(z))
        for key,q in aux.items():
            self.named('aux/'+key,dup(q))
            self.edge(A[key],self.conj(A['M'],A['aux/'+key]),1)
    def attach(self,H):
        I=self.ids
        for a in (0,1,2):self.edge(a,a,1,'1',H)
        def copy(x):
            if 'next/'+x not in I:
                self.named('next/'+x,H.val(H.ids[x]))
                self.edge(I['next/'+x],H.ids[x],1,'1',H)
            return I['next/'+x]
        x,m=I['X'],I['M']
        a=self.either(self.neg(x),copy('X'))
        b=self.either(m,copy('M'))
        self.edge(self.either(a,b),1,1)
        self.same_mass(m,copy('M'))
        self.row([I['1']]*unit,[m],False)
        for v in spec['time'][1]:self.same_mass(I[v],I['1'])
        for kind in ('time','aux','root'):
            if kind=='root':
                self.before=(len(self.col),len(self.edges))
                if self.t:break
                self.edge(x,0,1);self.edge(copy('X'),1,1)
            self.rel=kind=='aux'
            def idx(v):
                key=('aux/' if self.rel else '')+v.split('/')[-1]
                return copy(key) if '/' in v else I[key]
            for pairs,le in spec[kind][2]:
                L,R=([idx(v) for c,v in pairs for _ in range(s*c)] for s in (1,-1))
                self.row(L,R,le)
    def to_guard(self,H):
        for s in self.signs:
            for x in H.stars:self.edge(s,x,F(1,2),'*',H)
    def fingerprint(self):
        h=hashlib.sha256()
        for c in self.col:
            for u in c:h.update(u.to_bytes((N+7)//8,'little'))
        return h.hexdigest()

def run():
    delta_table()
    G=[Clock(i) for i in range(P)]
    for g in G:g.prepare()
    assert all(g.ids==G[0].ids for g in G)
    for i,g in enumerate(G):g.attach(G[(i+1)%P])
    for g,h in product(G,repeat=2):g.to_guard(h)
    assert all((g.stars,g.signs)==(G[0].stars,G[0].signs) for g in G)
    assert all(g.edges==G[1].edges for g in G[1:])
    assert G[1].edges.items()<G[0].edges.items()
    assert all(str(d) in ('0','1','1/2') for d in G[0].edges.values())
    # Independently check coincidences with * and both wrap-around destinations.
    for g in G:
        for (a,d,b),p in g.edges.items():
            if d=='*':
                for v in ('','1'):assert g.edges.get((a,v,b),p)==p
            else:assert b<len(G[(g.t+int(d or 0))%P].col)
    counts=Counter(d or '0' for a,d,b in G[1].edges)
    rows=G[1].export()
    extra=[[a,d,b,str(p)] for (a,d,b),p in G[0].edges.items() if (a,d,b) not in G[1].edges]
    save('guard',dict(all=rows,initial=extra))
    stats=dict(base=counts,initial=len(extra),period=P,atoms=N,unit=unit,physical=6*N*P,
               seeds=6*N,program=program,trace=trace,signals=G[0].signs,
               names=len(G[0].col),digest=[g.fingerprint() for g in G],
               tests=P*(counts['0']+counts['1']+P*counts['*'])+len(extra))
    save('clock',stats)
    print('one W, all ordered start/end phases,',stats['tests'],'comparisons;',stats['seeds'],'seeds;',stats['physical'],'points')
    return G
if __name__=='__main__':run()
