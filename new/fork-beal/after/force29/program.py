"""Generate every charged edge and identify individual outputs by elimination."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path('../closure21').resolve()))
from native import save,run,array,plus
def pack(row):return sum(v<<j for j,v in enumerate(row))
def row(w,n):return [(w>>i)&1 for i in range(n)]
class Span:
    def __init__(self):
        self.p={};self.src=[]
    def reduce(self,w):
        m=0
        while w:
            i=w.bit_length()-1
            if i not in self.p:break
            a,b=self.p[i];w^=a;m^=b
        return w,m
    def put(self,w):
        z,m=self.reduce(w)
        if not z:return False
        self.p[z.bit_length()-1]=z,m^(1<<len(self.src))
        self.src.append(w);return True
    def get(self,w):
        z,m=self.reduce(w)
        assert not z
        return m
class Model:
    def __init__(self,name,X):
        self.name=name;self.X=X;self.N=len(X);self.V={};self.edges=[]
        n=len(X[0]);ports=[s+str(i) for i in range(n)for s in ['p','q']]
        M=[[int(i^j==1)for j in range(2*n)]for i in range(2*n)]
        values=[plus('p'+str(j) for j,b in enumerate(x)if b) for x in X]
        self.src=['model '+name+' {',' port '+array(ports),' compare = '+str(M),
                  ' case '+str(self.N),'}','blank = other(p0,p0)','case domain = '+array(values)]
        def put(a,expr,V):
            self.src.append('read '+a+' = '+expr);self.V[a]=pack(V);return a
        self.raw=[put('x'+str(j),'compare(q'+str(j)+',domain)',v)for j,v in enumerate(zip(*X))]
        self.const=self.table('unit',[1]*self.N)
        self.zero=self.add(self.raw[0],self.raw[0])
    def table(self,k,v):
        self.src.append('read '+k+' = '+array(v))
        self.V[k]=pack(v);return k
    def op(self,x,y,paid):
        k='g'+str(len(self.edges));o='change'if paid else 'other'
        self.src.append(f'read {k} = {o}({x},{y})')
        self.V[k]=self.V[x]&self.V[y]if paid else self.V[x]^self.V[y]
        self.edges.append([o,x,y,k])
        return k
    def add(self,x,y):return self.op(x,y,False)
    def mul(self,x,y):return self.op(x,y,True)
    def fold(self,xs,fn):
        xs=list(xs)
        if not xs:return self.zero
        if len(xs)==1:return xs[0]
        h=len(xs)//2
        return fn(self.fold(xs[:h],fn),self.fold(xs[h:],fn))
    def linear(self,xs,m):return self.fold([x for i,x in enumerate(xs)if m>>i&1],self.add)
    def cost(self):return sum(o=='change'for o,*_ in self.edges)
    def check(self):
        vals,log=run(Path(sys.argv[1]).resolve(),self.name,'\n'.join(self.src)+'\n')
        for w,v in self.V.items():assert vals[w]==row(v,self.N),w
        assert self.cost()==log['cost']['change']==log['cost']['checker']
        return dict(receipt=log,edges=self.edges)
    def labels(self,Y):return [pack(t)for t in zip(*(row(self.V[k],self.N)for k in Y))]
def handoff(a,b,spare,fixture):
    X=fixture['X'];Q=fixture['Q']
    m=Model(('Wide'if spare else 'LeanCut')+str(a)+str(b),X)
    u=m.raw[:a];v=m.raw[a:]
    def mask(xs):return m.fold((m.add(x,m.const)for x in xs),m.mul)
    A=mask(v);B=mask(u);Z=m.add(A,B)
    Y=[A]+[m.mul(Z,m.add(x,v[i])if i<b else x)for i,x in enumerate(u)]
    if spare:Y.append(B)
    before=m.cost();assert before==2*a+b-2
    src=Y.copy();s=Span()
    for x in src:assert s.put(m.V[x])
    runto=sum(map(sum,Q))
    for x in src:
        if len(src)==runto:break
        for y in Y:
            if s.put(m.V[x]&m.V[y]):src.append(m.mul(x,y))
    assert len(src)==runto
    assert m.cost()==runto+a+b-4+int(not spare)
    # Start a fresh decoder. The only parents at the cut are transmitted bits.
    outputs=[m.linear(src,s.get(pack(v))) for v in zip(*Q)]
    R=array(Y);labels=m.labels(Y)
    assert len(set(labels))==runto+1
    live=m.table('alive',list(map(sum,Q)))
    for i,(truth,k)in enumerate(zip(zip(*Q),outputs)):
        q=m.table('goal'+str(i),truth)
        m.src.extend([f'prove force(unit,1,other({q},{k}),0)',f'prove derive({R},{q})'])
    m.src+=['refute covers(alive,goal0)','prove force(alive,1,goal0,"free")',
            'prove force(alive,0,goal0,0)',f'prove force({R},0,goal0,1)',
            f'prove force({R},{len(set(labels))},goal0,"infeasible")',
            f'refute covers({array(Y[1:a+1])},goal0)']
    return dict(a=a,b=b,pins=m.raw,code=Y,labels=labels,answers=outputs,
                encoder=before,decoder=m.cost()-before,**m.check())
if __name__=='__main__':
    import json
    data=json.loads(Path('core.json').read_text())
    programs=[]
    for f in data['cuts']:
        for spare in [False,True]:
            programs.append(handoff(f['a'],f['b'],spare,f))
    save('program.json',programs)
