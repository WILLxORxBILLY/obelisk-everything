"""A single anonymous live turn. No physical or statistical inputs."""
import json,csv,itertools,math
from pathlib import Path
from functools import reduce
from operator import xor
from collections import Counter
JS={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def add(xs):return reduce(xor,xs,0)
class Gate:
 def __init__(self,n,u=0):
    self.n=n
    self.v=v=(1<<(n-2)) if u else 32
    self.t=7
    self.m=m=v^7
    self.side=s={6:[9,10],8:[146,148]}[n][u]
    self.J=J=JS[n]
    self.all=range(1<<n)
    self.M=[add(b for i,b in enumerate(J) if (x>>i)&1) for x in self.all]
    self.B=B=lambda x,y:(self.M[x]&y).bit_count()&1
    self.T=T=lambda x,y:y^x*B(x,y)
    self.q=q=lambda x:(x.bit_count()+sum(B(x&((1<<i)-1),1<<i) for i in range(n) if x>>i&1))%2
    self.E=[1<<i for i in range(n)];self.U=[14,13,11,7]+self.E[4:]
    self.stock=P=sorted(set([0]+self.E+self.U+[32^(1<<(n-2))^m]))
    self.H=H=[x for x in self.all if B(x,m)]
    assert q(m)==q(v)==q(7)==B(7,v)==B(s,m)==1
    assert m not in P and all(B(m,c) or not B(s,c)for c in P)
    assert T(v,7)==m and T(v,m)==7
    for f in [self.E,self.U]:
        L=lambda p:add(x*B(p,x)for x in f)
        assert s==(L(v) if n==8 else L(7)^L(35)^(0 if u else 3))
 def forward(self,x):
    y=self.T(7,x)
    a,b=self.B(y,self.m),self.B(y,self.side)
    return y^(1-a)*self.side^b*self.m,a,b
 def test(self,y):return self.B(y,self.m)*self.B(y,self.side)
 def decode(self,y,a,b):return self.T(7,y^(1^a)*self.side^(b^1^a)*self.m)
 def audit(self):
    rows=[]; B,T,m,v,s=self.B,self.T,self.m,self.v,self.side
    observed=Counter()
    for x in self.all:
        z,a,b=self.forward(x)
        assert B(m,z)==1 and B(s,z)==0 and B(v,x)==a
        y=T(m,z);d=self.decode(y,a,b)
        assert d==T(v,x) and self.test(y)
        assert self.forward(d)==(z,a,b^a)
        for c in self.stock+[m]:
            out=T(c,z);back=T(c,y)
            assert self.test(out)==(c==m)
            assert B(m,back)*(1-B(s,back))==(c==m)
            observed[(B(m,out),B(s,out))]+=1
            assert (T(v,c)==7)==(c==m)
        rows.append([x,z,a,b,y,d])
    assert len({tuple(r[1:4]) for r in rows})==len(self.all)
    good=[y for x,z,a,b,y,d in rows if a==b==0]
    bad={T(c,z)for x,z,a,b,_,d in rows if a==b==0 for c in self.stock}
    assert all({B(p,x)for x in good}&{B(p,x)for x in bad}for p in self.all)
    tests=[t for t in self.all if B(t,m) and all(B(m,c)or not B(t,c)for c in self.stock)]
    return dict(v=v,m=m,s=s,stock=self.stock,rows=rows,eligible=tests,bad=sorted(bad),
                syllables=[[*k,c]for k,c in sorted(observed.items())])
 def full(self):
    B,T,m=self.B,self.T,self.m
    gate={w:{T(c,w) for c in self.all if c!=m}for w in self.H}
    for z,w in itertools.product(self.H,repeat=2):
        assert (T(m,z) in gate[w])==(z!=w and (not B(z,w) or z==w^m))
    def maxClique(s):
        H=[x for x in self.H if s==2 or self.q(x)==s]
        G={x:sum(1<<y for y in H if B(x,y)and y!=x^m)for x in H}
        best=[];nodes=0
        def visit(pre,A):
            nonlocal best,nodes
            if len(pre)>len(best):best=pre
            nodes+=1
            while A and len(pre)+A.bit_count()>len(best) and len(best)<self.n:
                b=A&-A;A^=b;y=b.bit_length()-1;visit(pre+[y],A&G[y])
        visit([],sum(1<<y for y in H))
        return dict(layer=s,size=len(H),maximum=len(best),witness=best,nodes=nodes)
    a,b,c=map(maxClique,range(3))
    assert c['maximum']==self.n
    def hold(D,candidates):
        caps=len(D);labels=math.ceil(len(self.all)/caps)
        assert len(set(D))==caps
        for x in self.all:
            r,i=divmod(x,caps)
            assert r<labels
            y=T(m,D[i])
            for op in candidates:
                assert (T(op,y)in D)==(op==m)
                assert (T(m,T(op,D[i]))in D)==(op==m)
        return [caps,labels,(labels-1).bit_length()]
    pos=[0]+[x for x in self.all if self.q(x)]
    for z in self.H:
        wrong={T(x,z)for x in pos if x!=m}
        for w in self.H:assert (T(m,w)in wrong)==(z!=w and self.q(z)==self.q(w) and (not B(z,w) or z==w^m))
    return dict(proof=[a,b,c],unrestricted=hold(c['witness'],self.all),
      positive=hold(a['witness']+b['witness'],pos),affine=hold(c['witness'][:2],self.all))
def screen():
 data={}
 for n in (6,8):
    frames=[Gate(n,i)for i in (0,1)]
    result=[g.audit()for g in frames]
    exact=[g.full()for g in frames]
    assert all(exact[0][k]==exact[1][k]for k in ['positive','unrestricted','affine'])
    packet=[r for r in csv.DictReader(open('../common/peer/packet.csv'))if r['phase']!='']
    cols=[]
    for r in packet:
        x=int(r['X'+str(n)])
        for g in frames:
            z,a,b=g.forward(x)
            assert g.test(g.T(g.m,z)) and g.decode(g.T(g.m,z),a,b)==g.T(g.v,x)
        if r['name']=='286':cols.append(x)
    assert len(cols)==512 and len(packet)==4096
    data[n]=dict(stamps=result,capacity=exact,packet=cols)
    print('Screen',n,'payload support',len(set(cols)),'stock',result[0]['stock'],
          'labels incl width',[(k,exact[0][k])for k in ('unrestricted','positive','affine')])
 Path('screen.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
if __name__=='__main__':screen()
