"""Closed native terms. Choices inside an issued word are dataflow."""
from pathlib import Path
from itertools import combinations
from collections import Counter
from hashlib import sha256
import json,sys,re
D=Path(__file__).resolve().parent
sys.path.insert(0,str(D.parent/'blueprint-pairfold'))
from pair import CELLS,STENCIL,step,table,I,II,BASE,perturb
from native import run as execute
A=[1,2,4,8]
P=[16,32,64,128]
def B(x,y):
    return sum((x>>i&1)*(y>>(i^s)&1) for i in range(8) for s in (1,2,4))&1
def actors(u):return [i^(15*u) for i in A]
def csv(a):return '['+','.join(map(str,a))+']'
def hx(b):return sha256(b).hexdigest()
def numbits(n,w):return [n>>i&1 for i in range(w)]
def cells(u):return [(f'a{i}',a) for i,a in enumerate(actors(u))]+[(f'p{i}',p) for i,p in enumerate(P)]
def masks(k):return list(combinations(range(4),k))
def fixture(u,s,style='cover'):
    k=len(s);r=[];hits=[];delta=[]
    if style=='pin':xy=[(16,32),(16,64) if k==2 else (64,128)]
    elif style=='blind':xy=[(16,32),(16,64),(32,64)]
    else:xy=[(240,48),(16,64)] if k==2 else [(48,64),(192,16)]
    for j,(x,y) in enumerate(xy):
        if style=='cover' and k==2 and j and r[0]:y=32
        d=0
        for i in s:
            v=actors(u)[i];h=B(v,x);hits.append(h)
            if h:d^=v
        r.append(B(y,d));delta.append(d)
    return r,hits,delta
class Native:
    def __init__(self,ports):
        names,vs=zip(*ports)
        assert len(names)==len(set(names))
        self.lines=['model Aperture {',' port '+csv(names),' compare = '+csv([csv(B(x,y) for y in vs) for x in vs]),'}']
        self.counter=0;self.tests=[];self.q={};self.ports=len(ports);self.cuts={}
        self.new('other(p0,p0)','nilp')
        self.new('compare(p0,p0)','zeroB')
        self.new('compare(p0,p1)','oneB')
    def new(self,expr,name=None):
        self.counter+=1
        z=name or 'z'+str(self.counter)
        self.lines.append(z+' = '+expr)
        return z.split()[-1]
    def cut(self,label):self.cuts[label]=len(self.lines)
    def do(self,op,*a):return self.new(op+'('+','.join(a)+')')
    def mul(self,a,b):return self.do('change',a,b)
    def invert(self,b):return self.xor('oneB',b)
    def xor(self,*terms):
        v=terms[0]
        for w in terms[1:]:v=self.do('other',v,w)
        return v
    def either(self,a,b):return self.do('branch',a,'oneB',b)
    def mux(self,b,x,y):return self.do('read',csv([x,y]),b)
    def pick(self,bs,xs):
        if not bs:return xs[0]
        return self.pick(bs[1:],[self.mux(bs[0],u,v) for u,v in zip(xs[::2],xs[1::2])])
    def tap(self,x,y):return self.do('compare',x,y)
    def audit(self,items,expected):
        assert len(items)==len(expected)
        self.tests.extend(zip(items,expected))
    def finish(self):
        vals,truth=zip(*self.tests)
        self.new(csv(vals),'read observed')
        self.q['observed']=list(truth)
        self.lines.append('prove force('+csv([0]*len(truth))+',0,other(observed,'+csv(truth)+'),0)')
        return ('\n'.join(self.lines)+'\n').encode()
    def identity(self):
        self.new('[line(a0,a1),line(a0,a2),line(a2,a3),line(p0,p1)]','case lanes')
    def access(self,requested,delivered,k,mode='live',style='cover'):
        valid='oneB'
        for e,a in zip(requested,delivered):
            want=self.tap(e,'lanes')
            seen=self.tap(e if mode=='split' else a,'lanes')
            eq=self.do('covers','[0,0,0,0]',self.xor(want,seen))
            valid=self.mul(valid,eq)
        xy=[('p0','p1'),('p0','p2') if k==2 else ('p2','p3')]
        if style=='blind':xy=[('p0','p1'),('p0','p2'),('p1','p2')]
        if style=='cover':
            lo=self.xor('p0','p1');hi=self.xor('p2','p3')
            xy=[(self.xor(lo,hi),lo),('p0','p2')] if k==2 else [(lo,'p2'),(hi,'p0')]
        bits=[];hit=[];vectors=[];back=[]
        for j,(x,y) in enumerate(xy):
            if j and k==2 and style=='cover':y=csv([self.mux(bits[0],'p2','p1')])
            ds=[]
            for idx,a in enumerate(delivered):
                if mode=='missing' and idx==0:
                    # An empty slot at a preinstalled close, with no call or undo.
                    ds.append('nilp');hit.append('zeroB');back.append('nilp')
                    continue
                initial='nilp' if mode=='omit' and idx==0 else x
                mid=self.do('braid',a,initial)
                if mode!='late':hit.append(self.tap(initial,mid))
                ds.append(self.xor(self.do('read',mid,'0'),initial))
                end=self.do('braid',a,mid)
                if mode=='late':hit.append(self.tap(initial,end))
                back.append(self.xor(self.do('read',end,'0'),initial))
            v=self.xor(*ds)
            vectors.append(v)
            bits.append(self.tap(y,csv([v])))
        if style=='cover':
            for i in range(k):valid=self.mul(valid,self.either(hit[i],hit[k+i]))
            frame=bits[1] if k==2 else self.xor(*bits)
        else:
            frame=bits[0]
            for t in bits[1:]:frame=self.either(frame,t)
        return valid,frame,bits,hit,vectors,back
    def check_access(self,res,u,s,mode='live',style='cover'):
        ok,f,bs,hits,vs,back=res;k=len(s)
        r,h,d=fixture(u,s,style)
        if mode in ('omit','missing'):
            assert k==2
            d[0]^=actors(u)[s[0]];h[0]=0;h[k]=0
            d[1]=actors(u)[s[1]]*h[k+1]
            r=[B(48,d[0]),0];r[1]=B(32 if r[0] else 64,d[1])
        if mode=='late':h=[0]*len(h)
        determined=r[1] if style=='cover' and k==2 else int(any(r))
        if mode not in ('omit','missing'):assert determined==u
        legal=int(mode in ('live','split','restored'))
        self.audit([ok,f]+bs+hits,[legal,determined]+r+h)
        for v,x in zip(vs+back,d+[0]*len(back)):
            self.audit([self.tap(f'{p}{i}',csv([v])) for p in ['a','p'] for i in range(4)],
                       [B(w,x) for w in actors(u)+P])
def panel(u,k,j):
    order=masks(k)
    n=Native(cells(u)+[('job',j)]);n.identity()
    b=[n.tap(f'p{i}','job') for i in range((len(order)-1).bit_length())]
    req=[n.pick(b,['a'+str(a[i]) for a in order+[order[0]]*((1<<len(b))-len(order))]) for i in range(k)]
    n.cut('select')
    bundle=[]
    for style in ['pin','blind','cover']:
        bundle.append((n.access(req,req,k,style=style),style));n.cut(style)
    for res,style in bundle:n.check_access(res,u,order[j],style=style)
    return n
def race(u):
    n=Native(cells(u)+[('copyA',actors(u)[0])]);n.identity()
    cases=[];req=['a0','a1']
    for m in ['live','clone','wrong','omit','restored','late','split','missing']:
        got=['copyA','a1'] if m in ['clone','split'] else ['a2','a3'] if m=='wrong' else req
        res=n.access(req,got,2,m)
        n.new(csv(res[2]+res[3]+[res[0],res[1]]),'read '+m+'Trace')
        cases.append((m,res));n.cut(m)
    for m,res in cases:n.check_access(res,u,(2,3) if m=='wrong' else (0,1),m)
    return n
def counts(s):
    return dict(sorted(Counter(re.findall(r'\b([a-z]+)\(',s)).items()))
def issue(n,name,exe,save):
    raw=n.finish();path=D/'native'/(name+'.obl')
    if save:path.write_bytes(raw)
    assert raw==path.read_bytes(),path
    flips=execute(exe,raw,n.q)
    core='\n'.join(n.lines[4:-2])
    seg={};last=4
    for k,i in n.cuts.items():
        seg[k]=[i-4,counts('\n'.join(n.lines[last:i])),hx('\n'.join(n.lines[4:i]).encode())]
        last=i
    return dict(name=name,ports=n.ports,bytes=len(raw),source=hx(raw),body=hx(core.encode()),fields=len(n.tests),
                flips=flips,expected=hx(csv(n.q['observed']).encode()),steps=len(n.lines)-6,ops=counts(core),cuts=seg)
if __name__=='__main__':
    exe=sys.argv[1];save='--record' in sys.argv
    for u in range(2):
        for k in [1,2,3]:
            for j,s in enumerate(masks(k)):
                record=issue(panel(u,k,j),('U' if u else 'E')+''.join(str(i+1) for i in s),exe,save)
                print(json.dumps(record,separators=(',',':')),flush=True)
        print(json.dumps(issue(race(u),'Race'+str(u),exe,save),separators=(',',':')),flush=True)
