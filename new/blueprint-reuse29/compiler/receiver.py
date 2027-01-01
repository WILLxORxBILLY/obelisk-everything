"""Ordered occurrence compiler. Unbounded masks and integers. No incidence input."""
from dataclasses import dataclass
from itertools import product
from collections import defaultdict
from math import prod

@dataclass(frozen=True)
class Edge:
    a:int
    b:int
    weight:int=1

class Tape:
    def __init__(self):
        self.layers=[];self.events=[];self.d=0;self.target=0
    def add(self,layer):
        if isinstance(layer,int):layer=[Edge(0,0)]*layer
        assert layer and all(type(e.weight)==int and e.weight>=0 for e in layer)
        self.layers.append(layer)
        return len(self.layers)-1
    def use(self,i,masks):
        assert 0<=i<len(self.layers) and len(masks)==len(self.layers[i]) and min(masks)>=0
        self.events.append((i,list(masks)))
    def interval(self,i,left):
        self.use(i,[((1<<j)-1)<<left for j in range(len(self.layers[i]))])
    def tap(self,site,bit):
        assert site>=0 and bit in (0,1)
        self.events.append((None,site))
        self.target|=bit<<self.d;self.d+=1
    def discover(self):
        # Reverse scan shares every still-active tap with earlier translations.
        q=[[0]*len(l) for l in self.layers]
        rows=defaultdict(int);pos=self.d
        for i,x in reversed(self.events):
            if i is None:
                pos-=1;rows[x]|=1<<pos
            else:
                for j,m in enumerate(x):
                    while m:
                        b=m&-m;m^=b
                        q[i][j]^=rows[b.bit_length()-1]
        assert pos==0
        return q
    def play(self,indices):
        state=ans=row=control=0;mass=1
        assert len(indices)==len(self.layers)
        for i,j in enumerate(indices):
            e=self.layers[i][j]
            if e.a!=control:return None
            mass*=e.weight;control=e.b
        if control:return None
        for i,x in self.events:
            if i is None:ans|=((state>>x)&1)<<row;row+=1
            else:state^=x[indices[i]]
        return ans,mass,state

class Basis:
    def __init__(self,dirs=()):
        self.rows={}
        for v in dirs:self.insert(v)
    def reduce(self,v,m=0):
        for i in sorted(self.rows,reverse=True):
            if (v>>i)&1:
                x,y=self.rows[i];v^=x;m^=y
        return v,m
    def insert(self,v,m=0):
        v,m=self.reduce(v,m)
        if v:self.rows[v.bit_length()-1]=v,m
        return v,m
    def gens(self):return [x for x,y in self.rows.values()]
    def __len__(self):return len(self.rows)

class Hull:
    def __init__(self,x):
        self.x=x;self.b=Basis()
    def add(self,x,dirs):
        self.b.insert(x^self.x)
        for v in dirs:self.b.insert(v)
    def has(self,x):return not self.b.reduce(x^self.x)[0]
    def overlap(self,other,goal):
        b=Basis(self.b.gens()+other.b.gens())
        return len(self.b)+len(other.b)-len(b) if not b.reduce(goal^self.x^other.x)[0] else -1

def hulls(layers,cols,backward):
    prev={0:Hull(0)};out=[prev];n=len(layers)
    for i in (reversed(range(n)) if backward else range(n)):
        h={}
        for edge,x in zip(layers[i],cols[i]):
            a,b=(edge.b,edge.a) if backward else (edge.a,edge.b)
            if a not in prev:continue
            z=prev[a].x^x
            if b not in h:h[b]=Hull(z)
            h[b].add(z,prev[a].b.gens())
        out.append(h);prev=h
    return out[::-1] if backward else out

class Plan:
    def __init__(self,tape,peel=True,cap=None,target=None):
        self.t=tape;self.q=q=tape.discover();self.goal=goal=tape.target if target is None else target
        self.b=Basis();self.null=[];self.keep=[];self.fixed=0;unit=1
        for i,(layer,col) in enumerate(zip(tape.layers,q)):
            if peel and len(layer)==2 and layer[0]==layer[1] and layer[0].a==0 and layer[0].b==0 and (
                i==0 or all(e.b==0 for e in tape.layers[i-1])):
                self.fixed^=col[0];unit*=layer[0].weight
                v,rel=self.b.insert(col[0]^col[1],1<<i)
                if not v:self.null.append(rel)
            else:self.keep.append(i)
        goal^=self.fixed
        self.z=z=self.b.reduce(goal)[0]
        L=[tape.layers[i] for i in self.keep]
        X=[[self.b.reduce(e)[0] for e in q[i]] for i in self.keep]
        self.cols=X
        F=hulls(L,X,False);B=hulls(L,X,True)
        self.hwidth=[sum((1<<r) if r>=0 else 0 for r in [f[k].overlap(b[k],z) for k in f.keys()&b.keys()]) for f,b in zip(F,B)]
        st={(0,0):(1,1)} if 0 in B[0] and B[0][0].has(z) else {}
        self.active=[len(st)];self.links=[];self.trials=0;used=len(st)
        if cap is not None and used>cap:raise OverflowError(used)
        for i,(es,xs) in enumerate(zip(L,X)):
            dst={};links=[]
            for a,(n,m) in st.items():
                for j,e in enumerate(es):
                    self.trials+=1
                    if a[0]!=e.a or e.b not in B[i+1]:continue
                    b=(e.b,a[1]^xs[j])
                    if not B[i+1][e.b].has(z^b[1]):continue
                    if b not in dst:
                        used+=1
                        if cap is not None and used>cap:raise OverflowError(used)
                    count,mass=dst.get(b,(0,0));dst[b]=(count+n,mass+e.weight*m)
                    links.append((a,j,b))
            self.links.append(links);st=dst;self.active.append(len(st))
        n,m=st.get((0,z),(0,0))
        self.count=n<<len(self.null);self.mass=(m*unit)<<len(self.null)
        self.result=(self.count,self.mass,self.count%2,bool(self.count))
        assert all(x<=y for x,y in zip(self.active,self.hwidth))
        self.live=[set(st)];self.incoming=[];self.forward=[]
        for links in reversed(self.links):
            pred=set();inc=defaultdict(list);fwd={}
            for a,j,b in links:
                if b not in self.live[-1]:continue
                pred.add(a);fwd[a,j]=b,len(inc[b]);inc[b].append((a,j))
            self.live.append(pred);self.incoming.append(dict(inc));self.forward.append(fwd)
        self.incoming.reverse();self.forward.reverse();self.live.reverse()
        self.bits=[(max([1]+list(map(len,d.values())))-1).bit_length() for d in self.incoming]
    def reconstruct(self,js,free):
        assert len(js)==len(self.keep) and 0<=free<1<<len(self.null)
        d=self.goal^self.fixed
        for i,j in zip(self.keep,js):d^=self.q[i][j]
        v,w=self.b.reduce(d)
        assert not v
        for i,u in enumerate(self.null):
            if free>>i&1:w^=u
        labels=[(w>>i)&1 for i in range(len(self.q))]
        for i,j in zip(self.keep,js):labels[i]=j
        return tuple(labels)
    def undo(self,out,receipts):
        assert len(receipts)==len(self.keep)
        path=[]
        for inc,k in reversed(list(zip(self.incoming,receipts))):
            if out not in inc or not 0<=k<len(inc[out]):raise ValueError('refused')
            out,j=inc[out][k];path.append(j)
        assert out==(0,0)
        return path[::-1]
    def choose(self,k):
        # Optional exact unrank. No implicit source for the rank.
        if not 0<=k<self.count:raise ValueError('outside')
        k,free=divmod(k,1<<len(self.null))
        rows=[{(0,self.z):1}]
        for links in reversed(self.forward):
            n=defaultdict(int)
            for (a,j),(b,index) in links.items():n[a]+=rows[-1][b]
            rows.append(n)
        now=(0,0);labels=[];receipts=[]
        for f in self.forward:
            rows.pop()
            for (a,j),(b,idx) in f.items():
                if a!=now:continue
                cnt=rows[-1][b]
                if k>=cnt:k-=cnt
                else:
                    now=b;labels.append(j);receipts.append(idx);break
        assert k==0 and now==(0,self.z) and labels==self.undo(now,receipts)
        return self.reconstruct(labels,free),receipts,free
    def summary(self):
        return dict(out=self.result,rank=len(self.b),free=len(self.null),peak=max(self.active),ceiling=max(self.hwidth),
          live=max(map(len,self.live)),states=sum(self.active),links=sum(map(len,self.forward)),trials=self.trials,
          receipt=sum(self.bits),peak_receipt=max(self.bits,default=0))
