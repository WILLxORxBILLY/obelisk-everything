"""Compile the disclosed literal DAG. Only the independent checker uses support counts."""
from pathlib import Path
import sys, json, math, hashlib
sys.path.insert(0,str(Path(__file__).resolve().parent))
from quadratic import Bank, Extract, Slots, source, X, ONE, ZERO, mul, evaluate

class Nodes:
    def __init__(self,n):
        self.n=n
        self.nodes=[('0',),('1',)]+[('raw',i) for i in range(n)]
        self.ids={v:i for i,v in enumerate(self.nodes)}
        self.cut={}
        self.ps={0:ZERO,1:ONE}
        self.ps.update({i+2:X(i) for i in range(n)})
    def add(self,op,*a):
        i=a[0]
        if op=='neg':
            if i<2:return 1-i
            if self.nodes[i][0]=='neg':return self.nodes[i][1]
        else:
            i,j=a=sorted(a)
            if op=='and':
                if not i or i==j:return i
                if i==1:return j
            else:
                assert op=='xor'
                if i==j:return 0
                if i==0:return j
                if i==1:return self.add('neg',j)
        t=(op,*a)
        if t not in self.ids:
            k=self.ids[t]=len(self.nodes)
            self.nodes.append(t)
            pp=[self.ps[u] for u in a]
            if None in pp:z=None
            elif op=='neg':z=pp[0]^ONE
            elif op=='and':z=mul(*pp)
            else:z=pp[0]^pp[1]
            self.ps[k]=z
        return self.ids[t]
    def build(self,code,w):
        e=list(range(2,2+self.n))+[0,1]
        for op,*a in code[len(e):]:
            e.append(self.add(op,*(e[j] for j in a)))
        return e[w]
    def fix(self,k,i,b):
        if k<2:return k
        op,*args=self.nodes[k]
        if op=='raw':return b if i==args[0] else k
        key=(k,i,b)
        if key not in self.cut:self.cut[key]=self.add(op,*(self.fix(j,i,b) for j in args))
        return self.cut[key]
    def consequences(self,k):
        seen=set()
        todo=[k]
        eqs=[]
        while todo:
            u=todo.pop()
            if u in seen:continue
            seen.add(u)
            op,*a=self.nodes[u]
            if op=='and':todo.extend(reversed(a))
            elif self.ps[u] is not None:eqs.append(ONE^self.ps[u])
        return [z for z in eqs if any(v.bit_count()==2 for v in z)][:2]

class Local:
    def __init__(self,n,eqs):
        self.n=n
        self.eqs=eqs
    def forward(self,v):return v
def compile_tree(raw,W=64,hybrid=True):
    sys.setrecursionlimit(max(sys.getrecursionlimit(),len(raw)*3))
    p=Extract(raw,False)
    h=p.n
    k=Nodes(h)
    start=k.build(p.code,p.w)
    live={start:1}
    levels=[]
    transitions={}
    leaf={}
    for i in range(h+1):
        nexts={}
        types=dict(true=0,false=0,field=0,dropped=0)
        expanded=0
        for u,multiplicity in sorted(live.items(),key=lambda t:(-t[1],t[0])):
            key=(i,u)
            if u<2:
                types[['false','true'][u]]+=multiplicity
                leaf[key]=u
                continue
            eq=k.consequences(u) if hybrid else []
            if len(eq)==2 and any(v.bit_count()==2 for z in eq for v in z):
                leaf[key]=Slots(Local(h,eq),2)
                types['field']+=multiplicity
                continue
            assert i<h
            if expanded==W:
                leaf[key]=1
                types['dropped']+=multiplicity
                continue
            expanded+=1
            child=transitions[key]=[k.fix(u,i,b) for b in (0,1)]
            for j in child:nexts[j]=nexts.get(j,0)+multiplicity
        levels.append(dict(depth=i,states=len(live),expanded=expanded,**{t:str(v) for t,v in types.items()}))
        live=nexts
        if not live:break
    load={}
    for (i,u),t in leaf.items():
        load[i,u]=(t<<(h-i)) if type(t)==int else t.cap('0'*i)
    for (i,u),ab in reversed(transitions.items()):
        load[i,u]=sum(load[i+1,j] for j in ab)
    def cap(v):
        u=start
        for i in range(len(v)+1):
            if i==len(v):return load[i,u]
            if (i,u) in leaf:
                t=leaf[i,u]
                return (t<<(h-len(v))) if type(t)==int else t.cap(v)
            u=transitions[i,u][int(v[i])]
    return cap,dict(width=W,hybrid=hybrid,U=str(cap('')),levels=levels,visits=len(load),gates=len(k.nodes))

def threshold(B,variables,t):
    g=B.gate
    s=[B.n+1]*(t+1)
    for i in reversed(variables):
        s=[B.either(g(g(i),v),g(i,s[j-1] if j else B.n)) for j,v in enumerate(s)]
    return s[t]

def fixture(h,t,r):
    p=2*t+1
    B=Bank(h)
    g=B.gate
    lo=threshold(B,range(p),t)
    ball=threshold(B,range(p,h),t)
    high=h+1
    for i in range(2):
        z=p+4*r+i
        for j in range(i*r,(i+1)*r):z=B.xor(z,g(p+j,p+2*r+j))
        high=g(high,g(z))
    for j in range(p+4*r+2,h):high=g(high,g(j))
    return B,B.either(g(lo,ball),g(g(lo),high))
def exercise(n,k,t,r):
    h=2*((n-k-2)//2)
    p=2*t+1
    B,en=fixture(h,t,r)
    raw=B.encode(en,[])['raw']
    c,d=compile_tree(raw,p)
    assert c('')<=1<<(h-2)
    path=[]
    v=''
    while len(v)<h:
        size=1<<(h-len(v))
        children=[c(v+b) for b in '01']
        assert sum(children)<=c(v)<size
        path.append(dict(prefix=v,m=str(size),U=str(c(v)),left=str(children[0]),right=str(children[1])))
        v+='0' if children[0]<size//2 else '1'
    assert c(v)==0 and evaluate(h,B.ops,en,v)==0
    # Independent audit and exact source.
    t0=sum(math.comb(h-p,j) for j in range(t+1))
    actual=(1<<(p-1))*(t0+2**(4*r))
    assert actual<1<<k and c('')==(1<<(p-1))*(t0+2**(h-p-2))
    tests=[(list(map(int,v)),0),([0]*h,1)]
    safe=B.gate(en)
    clean=B.encode(safe,[(x,1-y) for x,y in tests])
    B.ops.pop()
    planted=source(B,en,n-h)
    assert B.encode(en,tests)['raw']==raw
    from quadratic import parse
    H,ops,(on,out)=parse(planted['raw'],False)
    for w,a in tests:
        ans=[]
        for bit in (0,1):
            full=w+[bit]*(n-h)
            assert evaluate(n,ops,on,full)==1
            ans.append(evaluate(n,ops,out,full))
        assert ans==[a,0]
    plain=compile_tree(raw,p,False)[1] if h<=60 else None
    low=compile_tree(raw,1)[1]
    assert int(low['U'])>1<<(h-2)
    if plain:assert int(plain['U'])>1<<(h-2)
    def brief(obj):
        return {k:(hashlib.sha256(v.encode()).hexdigest() if k in ('raw','cnf') else v)
                for k,v in obj.items() if k!='cases'}
    info=dict(n=n,k=k,t=t,r=r,h=h,p=p,tail=t0,actual=str(actual),budget=str(1<<(h-2)),
              chosen=v,path=path,compiled=d,plain=plain,thin=low,G1=brief(planted),
              clean=brief(clean),predicate=brief(B.encode(en,tests)))
    if h<=60:info.update(model=clean['cases'],cnf=clean['cnf'],raw=clean['raw'],printed=planted['raw'])
    print('G1',n,'H',len(planted['raw']),'V,L',clean['V'],clean['L'],'states',d['visits'],
          'marks',actual,'U',c(''),'ceiling',1<<(h-2),'selected',v)
    return info

def audit():
    b,en=fixture(12,1,1)
    raw=b.encode(en,[])['raw']
    tests=[]
    for w,hybrid in [(1,True),(3,True),(3,False)]:
        c,d=compile_tree(raw,w,hybrid)
        def rec(v):
            z=c(v)
            if len(v)==12:
                true=evaluate(12,b.ops,en,v)
                assert true<=z<=1
                return true
            assert c(v+'0')+c(v+'1')<=z<=1<<(12-len(v))
            return rec(v+'0')+rec(v+'1')
        tests.append(dict(width=w,hybrid=hybrid,true=rec(''),U=c(''),nodes=8191))
    print('PASS all binary prefixes',tests)
    return tests

if __name__=='__main__':
    doc=dict(tests=audit(),cases=[exercise(81,27,2,5),exercise(256,64,5,12)])
    path=Path(__file__).with_suffix('.json')
    data=json.dumps(doc,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(data)
    assert data==path.read_text()
    print('PASS',len(data),'bytes')
