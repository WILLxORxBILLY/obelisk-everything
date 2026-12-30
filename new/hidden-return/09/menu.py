"""Emit every comparison. Input n is the little-endian base-six program integer."""
from machine import *
from itertools import combinations,product,permutations
from pathlib import Path
from fractions import Fraction as F
import sys
sys.path.insert(0,str(Path('../07').resolve()))
from recurrent import G
K=4096
fixed=('U','pinx','piny')
def pin(n):return dict(zip(fixed,[F(1,K*2**(n*i)) for i in range(3)]))
class Book:
    def __init__(self):
        self.pairs={};self.order={};self.copies=[]
    def pair(self,x,y,k,lag='0'):
        assert -1<=k<=1 and lag in ('0','1','*')
        self.order.setdefault(x,len(self.order));self.order.setdefault(y,len(self.order))
        if lag=='0' and x>y:x,y=y,x
        if x==y and lag=='0':
            assert k==1
            return
        assert self.pairs.setdefault((x,lag,y),F(k))==k,(x,y,k,lag)
    def cross(self,x,y,p,q,j,lag='0'):
        assert max(0,p+q-1)<=j<=min(p,q)
        self.pair(x,y,1-2*(p+q)+4*j,lag)
    def wait(self,x,y):
        self.copies.append((x,y))
    def freeze(self,x):self.pair(x,x,1,'*')
    def export(self,filename):
        for (x,l,y),p in self.pairs.items():
            if l=='*':
                for a,b in ((x,y),(y,x)):
                    assert self.pairs.get((a,'*',b),p)==p
                    assert self.pairs.get((a,'0',b),p)==p
                    assert self.pairs.get((a,'1',b),p)==p
        D=dict(names=list(self.order),rows=[[self.order[x],l,self.order[y],str(p)] for (x,l,y),p in self.pairs.items()])
        if filename:save(filename,D)
        return dict(names=len(self.order),rows=len(self.pairs),domains=dict(Counter(l for x,l,y in self.pairs)))
def flag(a,k):return 'col.'+a+'.'+str(k)
def calendar(B):
    bits=['X','A','B','C','S0','S1','S2','nA','nB','M','P','Q','bad','good','join1','join2']
    colors=['T','F','Z']+bits
    graph=[]
    def edge(a,b,d=0,lag='0'):graph.append((a,b,F(d),lag))
    for a,b in combinations(colors[:3],2):edge(a,b)
    thin={'X','A','S0','S1','S2'}
    for a in bits:edge(a,'Z')
    for a in ('nA','nB'):edge(a,'T',F(1,2))
    for i,j in combinations(range(7),2):
        rest=int(i!=0)
        edge(bits[i],bits[j],(1+(G[i][j]+rest)/2)/2)
    for s in bits[4:7]:edge('X',s,F(1,2),'*')
    for a in 'ABC':edge(a,'T',F(1,2))
    edge('bad','good')
    tests=[]
    def tri(a,b,c):
        u='h'+str(len(tests));v='j'+str(len(tests))
        tests.append((a,b,c,u,v))
        colors.extend((u,v))
        for x,y in [(u,v),(u,c),(v,c),(u,a),(v,b)]:edge(x,y)
    for j,(x,y) in enumerate([('B','nA'),('C','nB')],1):
        r='join'+str(j)
        tri(y,'M',r);tri(r,'F',x)
    tri('P','Q','T');tri('P','Q','M')
    tri('M','T','P');tri('M','T','Q');tri('bad','M','F')
    B.freeze('G')
    for a in colors:
        for k in range(1 if a in thin else 2):
            B.pair(flag(a,k),'G',-F(1,3))
            if a in ('T','F','Z'):B.freeze(flag(a,k))
        if a not in thin:B.pair(flag(a,0),flag(a,1),-F(1,3))
    for x,y,d,l in graph:
        for i,j in ([(0,0)] if x in thin or y in thin else product(range(2),repeat=2)):
            p=d/3 if i==j else (1-d)/6
            B.pair(flag(x,i),flag(y,j),4*p-F(1,3),l)
    for k in (0,1):
        if k==0:
            B.wait(flag('nA',k),flag('A',k));B.wait(flag('nB',k),flag('B',k))
        for s,a in ((1,'T'),(-1,'F')):B.pair('Cref',flag(a,k),s*(-1)**k*F(2,3))
        for s,a in ((1,'bad'),(-1,'good')):B.pair('notEntry',flag(a,k),s*(-1)**k*F(2,3))
    return dict(colors=colors,tests=tests,graph=graph,thin=sorted(thin))
def half(B,x):
    v=B.pairs[min('Cref',x),'0',max('Cref',x)]
    for k in (0,1):
        for s,a in ((1,'T'),(-1,'F')):B.pair(x,flag(a,k),v*s*(-1)**k*F(2,3))
    for a in ('P','Q'):
        for k in (0,1):B.pair(flag(a,k),x,0,'*')
def group(rows):
    # +/- orientation of each shared reference can be reversed for a whole row.
    groups=[];plan={}
    for i in sorted(range(len(rows)),key=lambda i:-sum(map(len,rows[i][:2]))):
        L,R,le=rows[i]
        for j,g in enumerate(groups+[{}]):
            ok=False
            for s in (1,-1):
                d={x:-s for x in L}|{x:s for x in R}
                if all(g.get(x,a)==a for x,a in d.items()):
                    g.update(d);plan[i]=(j,s);ok=True;break
            if ok:
                if j==len(groups):groups.append(g)
                break
    return groups,[plan[i] for i in range(len(rows))]
def general(S,n):
    B=Book();clock=calendar(B)
    p={k:F(1,K) for k in S.bound}|pin(n)
    def mass(L):return sum((p[k] for k in L),F())
    assert max(len(x) for x in S.copies.values())==1
    for a in p:B.pair(a,'Cref',2*p[a]-1)
    for a,b in combinations(p,2):B.cross(a,b,p[a],p[b],0)
    def subset(a,L):
        q=mass(L);B.pair(a,'Cref',2*q-1)
        for x in L:B.cross(a,x,q,p[x],p[x])
    subset('notEntry',names[1:])
    ins=sorted(S.copies)
    outs=[S.copies[a][0] for a in ins]
    assert len(set(outs+ins))==2*len(ins) and not set(fixed)&set(ins+outs)
    for i in range((len(ins)-1).bit_length()):
        tag='slot'+str(i);B.freeze(tag);B.pair(tag,'Cref',0)
        for j,(a,b) in enumerate(zip(ins,outs)):
            for v in (a,b):B.cross(tag,v,F(1,2),p[v],p[v]*((j>>i)&1))
    subset('from',ins);subset('to',outs)
    B.wait('from','to')
    for a,q in pin(n).items():
        h='other.'+a;d='ge.'+a;f='geNext.'+a
        v=(1+q)/2
        for x,y in ((h,q),(d,v),(f,v)):B.pair(x,'Cref',2*y-1)
        B.cross(a,h,q,q,q*q,'*')
        for x,y,m in [(a,d,q),(a,f,q*q),(h,d,q*q),(h,f,q)]:
            B.cross(x,y,q,v,m)
        B.cross(d,f,v,v,v-q+q*q)
        B.wait(f,d)
    sets,plan=group(S.linear)
    for i,g in enumerate(sets):
        b='base'+str(i);B.pair(b,'Cref',0);half(B,b)
        for x,s in g.items():B.cross(b,x,F(1,2),p[x],p[x]*int(s==1))
    for i,((L,R,le),(j,s)) in enumerate(zip(S.linear,plan)):
        x='row'+str(i);b='base'+str(j)
        l,r=mass(L),mass(R)
        slack=F(len(R),K) if le else F()
        q=F(1,2)+l+slack-r
        B.pair(x,'Cref',2*q-1);half(B,x)
        for v in L+R:B.cross(x,v,q,p[v],p[v]*int(v in L))
        B.pair(b,x,s*(1-2*(l+r+slack)))
    return B,dict(calendar=clock,linear=S.linear,base=sets,share=plan,slots=list(zip(ins,outs)),sizes=p,K=K)
def simple(B):
    for a,b in B.copies:B.pair(a,b,1,'1')
def merge(B):
    pairs=B.copies[:];levels=[];R='ref';B.freeze(R)
    while len(pairs)>1:
        Ftag='tag'+str(len(levels));B.freeze(Ftag);B.pair(Ftag,R,0)
        news=[];lev=[]
        for i in range(0,len(pairs)-1,2):
            pref=Ftag+'.'+str(i//2)+'.'
            u,v=pref+'U',pref+'V'
            news.append((u,v));lev.append([pairs[i],pairs[i+1],pref])
            for j,(a,b) in enumerate(pairs[i:i+2]):
                s=(-1)**j
                for h,y in ((a,u),(b,v)):
                    k=pref+'k'+str(j)+y[-1]
                    B.pair(k,R,-F(1,2));B.pair(k,Ftag,s*F(1,2))
                    for l in (h,y):
                        B.pair(l,R,0);B.pair(l,Ftag,0);B.pair(k,l,F(1,2))
                    if y==v:
                        w=pref+'W'+str(j)
                        for g in [R,Ftag,h]:B.pair(w,g,0)
                        B.pair(w,k,F(1,2))
                        B.pair(a,w,0,'*')
        if len(pairs)%2:news.append(pairs[-1])
        pairs=news;levels.append(lev)
    B.pair(*pairs[0],1,'1')
    return levels
if __name__=='__main__':
    import copy
    S=System().compile()
    result=[]
    for n in (0,1,5,11,24):
        B,D=general(S,n);T=copy.deepcopy(B)
        direct=len(B.order)
        simple(B);L=merge(T)
        counts=B.export('menu' if n==5 else None),T.export('single' if n==5 else None)
        assert counts[1]['names']==direct+1+len(L)+8*(len(B.copies)-1)
        if n==5:
            save('program',dict(edges=edges,pc=pc,rows=S.rows,dup=S.dup,copies=S.copies))
            save('layout',D|dict(levels=L))
        result.append(counts)
    assert all(x==counts for x in result)
    print('guard',counts,len(D['base']),'reference signs')
    save('counts',dict(direct=counts[0],single=counts[1],bases=len(D['base']),terms=len(S.bound),rows=len(S.linear),colors=len(D['calendar']['colors'])))
