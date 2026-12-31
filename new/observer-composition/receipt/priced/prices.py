"""Exact acquisition and restoration. No enumeration of a power set of histories."""
from itertools import product, combinations_with_replacement
from functools import lru_cache
from heapq import heappush,heappop
from pathlib import Path
import json,sys

def pay(w,c):
    return sum(c['abc'.index(i)] for i in w)
def hit(x,y):
    return sum((x>>j&1)*(y>>(j^1)&1) for j in range(4))%2
def turn(x,a):
    return x^(hit(x,a)*a)
def y(x):
    return [hit(x,k) for k in (1,3,6,14)]
def challenge(x):
    v=y(x)
    return sum((i^v[0])<<(2-j) for j,i in enumerate(v[1:]))

class Trial:
    def __init__(self,X,A,C):
        self.X=tuple(X);self.A=A;self.C=C
        self.ops={h:{x:turn(x,a) for x in range(16)} for h,a in zip('abc',A)}
        self.start=tuple((x,x) for x in X)
    def trace(self,x,w,samples):
        states=[x]
        for i in w:states.append(self.ops[i][states[-1]])
        readings=[hit(1,h) for h in states]
        hits=sum(a!=b for a,b in zip(states,states[1:]))
        r=dict(x=x,word=w,states=states,readings=readings,samples=samples,price=pay(w,self.C),hits=hits,misses=len(w)-hits)
        if self.A==[2,5,8]:
            r['y']=y(x)
            assert [readings[i] for i in samples]==y(x)
        return r
    def traces(self,rows,restore):
        # All routing choices determined by the recorded sensor bits and program position.
        policy={};out=[]
        for x,(w,samples) in zip(self.X,rows,strict=True):
            tr=self.trace(x,w,samples)
            if restore:assert tr['states'][-1]==x
            key=()
            for i in range(len(w)+1):
                cmd=(i in samples)
                assert policy.setdefault(('read',key,i),cmd)==cmd
                if cmd:key+=(tr['readings'][i],)
                a=w[i] if i<len(w) else '.'
                assert policy.setdefault(('issue',key,i),a)==a
            assert policy.setdefault(('end',key),x)==x
            out.append(tr)
        assert len({tuple(t['readings'][i] for i in t['samples']) for t in out})==len(self.X)
        return out
    def part(self,z):
        return tuple(g for b in (0,1) for g in [tuple((x,u) for x,u in z if hit(1,u)==b)] if g)
    def step(self,z,a):
        return self.part(tuple((x,self.ops[a][u]) for x,u in z))
    def fixed(self,restore):
        # Dijkstra on complete partitions of labelled ACTUAL current states.
        q=[(0,'',self.part(self.start))];seen=set()
        while q:
            c,w,z=heappop(q)
            if z in seen:continue
            seen.add(z)
            if all(len(g)==1 and (not restore or g[0][0]==g[0][1]) for g in z):return c,w,len(seen)
            for a,t in zip('abc',self.C):
                v=tuple(sorted(u for g in z for u in self.step(g,a)))
                heappush(q,(c+t,w+a,v))
        raise ValueError('not solvable')
    def adaptive(self,restore):
        # Dijkstra up to the first split. Each nontrivial child is strictly smaller.
        @lru_cache(None)
        def branch(z):
            seen=set()
            q=[(0,z)]
            best=float('inf')
            while q:
                c,v=heappop(q)
                if c>=best:break
                if v in seen:continue
                seen.add(v)
                if len(z)==1 and (not restore or v[0][0]==v[0][1]):return c
                for a,t in zip('abc',self.C):
                    u=self.step(v,a)
                    if len(u)==1:heappush(q,(c+t,u[0]))
                    else:best=min(best,c+t+max(map(branch,u)))
            return best
        val=max(map(branch,self.part(self.start)))
        return val,branch.cache_info().currsize
    def audit(self,restore,wf,rows,expected):
        f,word,k=self.fixed(restore)
        a,m=self.adaptive(restore)
        assert (f,a)==expected
        assert pay(wf[0],self.C)==f
        fr=self.traces([wf]*len(self.X),restore)
        ar=self.traces(rows,restore)
        assert max(t['price'] for t in ar)==a
        return dict(fixed=f,adaptive=a,partitions=k,subproblems=m,
                    fixedWord=wf[0],fixedSamples=wf[1],fixedRows=fr,rows=ar)
pathRules=['abacba','abacbaabc','abaabcbac','abaabcbaab','abacbab','abacbaac','ababcbac','ababcbaba']
def pathPlan(x):
    i=challenge(x)
    return pathRules[i],[0,1,3,(6,8,6,7)[i//2]]
def check():
    affine=Trial(range(16),[2,5,8],[2,3,5])
    sparse=Trial((0,1,5,13),[2,6,10],[1,1,1])
    assert len(set(tuple(y(x)) for x in affine.X))==16
    for j,label in enumerate('abc'):
        for x in affine.X:
            v=y(x)
            v[j],v[j+1]=v[j+1],v[j]
            assert y(affine.ops[label][x])==v
    known=('abacba',[0,1,3,6])
    data={}
    a=affine.audit(True,('abacbaabcaba',[0,1,3,6]),[pathPlan(x) for x in affine.X],(34,27))
    a.update(actors=affine.A,prices=affine.C,open=affine.audit(False,known,[known]*16,(17,17)))
    data['path']=a
    sp=sparse.audit(True,('abccba',[1,2,3]),[('ba',[1,2]),('bbcc',[1,3]),('bbc',[1,3]),('baa',[1,2])],(6,4))
    sp.update(actors=sparse.A,prices=sparse.C,open=sparse.audit(False,('abc',[1,2,3]),[(w,[1,2]) for w in ['ba','bc','bc','ba']],(3,2)))
    data['sparse']=sp
    checks=[]
    for α,β,γ in combinations_with_replacement(range(1,6),3):
        t=Trial(range(16),affine.A,[α,β,γ])
        c=3*α+2*β+γ
        f=t.fixed(True)[0]
        q=t.adaptive(True)[0]
        assert f==2*c and q==max(4*α+3*β+2*γ,5*α+4*β+γ)
        assert t.fixed(False)[0]==t.adaptive(False)[0]==c
        checks.append([α,β,γ,c,f,q])
    data['monotone']=checks
    t=Trial(range(16),affine.A,[5,3,2])
    data['descending']=dict(costs=t.C,diagnosis=t.fixed(False)[0],
                            restored=t.fixed(True)[:2],adaptive=t.adaptive(True)[0])
    assert data['descending']['restored'][0]==40<2*data['descending']['diagnosis']
    print('Affine total turns, open 17/17, restored 34/27. Sparse 3/2 and 6/4.',len(checks),'monotone price triples.')
    return data
def write(path,text):
    p=Path(path)
    if '--write' in sys.argv:p.write_text(text)
    assert p.read_text()==text,path
if __name__=='__main__':
    values=check()
    write('results.json',json.dumps(values,indent=2)+'\n')
