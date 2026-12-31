"""Fixed-body native implementation. No target outputs enter emitted assignments."""
from pathlib import Path
import sys,re,json
from collections import Counter
HERE=Path(__file__).resolve().parent
PREV=HERE.parent/'blueprint-quadratic'
sys.path.append(str(PREV))
from rack import Rack,execute
from emit import Machine,B,csv,cols,sha
from fixtures import frame,reference,dump,axes
ACTORS={
 'paper':[512,832,192,73,125,948,3,515,26,164,1,236,97],
 'seven':[759,319,884,832,704,97,82],
 'best7':[1020,756,97,836,790,268,880],
 'five':[140,538,553,708,884],
 'eight':[23,142,178,212],
 'alt8':[43,77,113,232]}
MATRIX=[96,80,136,308,522,521,68,131,304,651]
F=[1,1,2,4,8,8]
D={6:[32,16,8,52,10,9],8:B[8]}
PREP={
 'paper':[(1,2),(64,128),(3,512),(4,32),(36,128),(1,64),(8,65),(32,65),(256,512),(64,768),(8,16),(2,24),(16,36),(52,73),(52,192),(24,244),(244,832)],
 'seven':[(512,64),(576,256),(16,64),(32,64),(4,80),(84,96),(2,1),(3,52),(128,576),(55,704),(8,256),(264,55),(832,52),(96,1),(80,2)],
 'best7':[(256,4),(512,260),(16,772),(32,64),(788,96),(128,884),(8,1012),(256,1012),(1,96),(772,64),(2,788),(260,8),(4,884)],
 'eight':[(128,16),(4,128),(2,144),(132,146),(1,22),(8,144),(152,22),(32,146),(64,16),(80,132)],
 'five':[(8,512),(4,512),(128,516),(520,644),(2,520),(522,16),(1,520),(521,32),(64,644),(256,516),(772,64),(836,32),(868,16)]}
def metric(n):
    return B[n]+([128,64,512,256] if n==6 else [])
def header(n,f,q):
    m=metric(n)
    names=(['p'+str(i) for i in range(n)]+['r'+str(i) for i in range(n)]+
           ['ask','arg','reader','shadow']+['aux'+str(i) for i in range(len(m)-n)])
    v=axes(n)+f+list(q)+[f[0]]+axes(len(m))[n:]
    mat=[csv((cols(m,a)&b).bit_count()&1 for b in v) for a in v]
    return ('model Installed {\n port '+csv(names)+'\n compare = '+csv(mat)+'\n}\n').encode()


class Lift(Rack):
    def __init__(self,n,u,q,variant,schedule,mode='ok',direct=False):
        self.r=n
        self.variant=variant; self.schedule=schedule; self.direct=direct
        assert variant in ACTORS and ((n==8)==(variant in ['eight','alt8']))
        self.n=len(metric(n))
        self.mode=mode;self.g=False; self.F=frame(n,u)
        self.axes=['p'+str(i) for i in range(n)]
        self.sites=['r'+str(i) for i in range(n)]
        self.aux=['aux'+str(i) for i in range(self.n-n)]
        self.all=self.axes+self.aux
        self.v=dict(zip(self.all,axes(self.n)))
        self.v.update(zip(self.sites,self.F))
        self.v.update(zip(['ask','arg','reader'],q)); self.v['shadow']=self.F[0]
        self.width={a:0 for a in self.v};self.inputs=list(self.v)
        self.head=header(n,self.F,q)
        self.b=lambda a,b:(cols(metric(n),a)&b).bit_count()&1
        self.src=[];self.contacts=[];self.tests=[];self.phases={};self.samples={};self.last=0
        self.readings=set();self.returns=[];self.lifts=[];self.live=0;self.peak=0
        self.fixed=dict(zip(axes(self.n),self.all));self.records=[]
        self.zero=self.op('other','p0','p0',value=0)
        self.fixed[0]=self.zero
        self.ones=(1<<n)-1
        self.pin='p4'
    def fixed_vector(self,v):
        if v not in self.fixed:
            x=next((u for u in self.fixed if u and v^u in self.fixed),None)
            if x is None:
                x=v&-v
                self.fixed_vector(v^x)
            self.fixed[v]=self.sum(self.fixed[x],self.fixed[v^x])
        return self.fixed[v]
    def prepare(self):
        for a,b in PREP.get(self.variant,[]):
            if a^b not in self.fixed:
                self.fixed[a^b]=self.sum(self.fixed[a],self.fixed[b])
        self.actors=[self.fixed_vector(a) for a in ACTORS[self.variant]]
        self.cut('actors')
    def eq(self,a,b):
        diff=self.sum(a,b)
        flags=[self.bit(q,diff) for q in self.all]+['0']
        return self.op('covers',csv([0]*len(flags)),csv(flags),value=int(self.v[diff]==0),w=1)
    def forward(self,a,label):
        v=a
        for p in self.actors:v=self.turn(p,v,'transport',(label=='Q' and (not self.direct or self.schedule=='serial')) or (label.startswith('cert') and not self.direct))
        if a in self.readings:self.readings.add(v)
        self.live+=1; self.peak=max(self.live,self.peak)
        self.lifts.append([label,a,v,None])
        return v
    def reverse(self,a,v):
        w=v
        if self.mode=='damage' and a=='ask':w=self.sum(w,self.all[-1])
        tag=next(r[0] for r in self.lifts if r[2]==v)
        for p in self.actors[::-1]:w=self.turn(p,w,'transportUndo',(tag=='Q' and (not self.direct or self.schedule=='serial')) or (tag.startswith('cert') and not self.direct))
        self.live-=1
        row=next(r for r in self.lifts if r[2]==v)
        row[-1]=w
        self.returns.append(self.eq(w,a))
        return w
    def project(self,v):
        # I + orthogonal projection to each hyperbolic pair, with no indexed reads.
        for i in range(0,len(self.aux),2):
            a,b=self.aux[i:i+2]
            both=self.fixed_vector(3<<(self.r+i))
            v=self.sum(*(self.turn(p,v,'extract') for p in (a,b,both)))
        return v

    def visit(self,V,x,y,service=True):
        d=[];first=[];middle=[]
        dyn=not self.direct or (self.schedule=='serial' and (x in self.readings or y in self.readings))
        for i,v in enumerate(V):
            a=w=v; p=x
            if i<2 and self.mode=='cross':w=V[i^1]
            if i==0 and self.mode=='off':w=self.zero
            if i==0 and self.mode=='hole':p=self.zero
            if i==0 and self.mode=='alias':a=w=V[1]
            if i==0 and self.mode=='both':a=w='shadow'
            if i==0 and self.mode=='drift' and service:a=V[1]
            f=self.turn(a,y,'first',dyn)
            m=self.turn(p,f,'middle',dyn)
            h=self.turn(w,m,'last',dyn)
            if not service:
                first.append(self.sum(f,y)); middle.append(self.bit(f,m))
            d.append(self.sum(m,h))
            for actor in (w,p,a): h=self.turn(actor,h,'undo',dyn)
            self.returns.append(self.eq(h,y))
        if not service:return first,middle,d
        return self.sum(*d)
    def corrected(self,V,x,y,X,Y):
        R=self.visit(V,x,y)
        if self.mode=='wrongC':
            c=self.bit(self.project(x),self.project(y))
            out=self.sum(R,Y,self.choose(c,X))
        elif self.schedule=='serial':
            c=self.bit(x,y)
            out=self.sum(R,Y,self.choose(c,X))
            self.readings.add(out)
        else:
            c=None
            out=self.sum(R,self.turn(X,Y,'correct',not self.direct and Y not in self.inputs))
        self.records.append([x,y,c,R,out])
        return out
    def calibrate(self,V):
        unit=self.fixed_vector(self.ones)
        t=self.fixed_vector(cols(D[self.r],self.ones))
        a,_,d=self.visit(V,self.pin,t,False)
        h=self.forward(self.pin,'pilot')
        _,m,_=self.visit(V,self.pin,h,False)
        self.reverse(self.pin,h)
        checks=[self.eq(self.sum(*a),unit),self.conj(*m)]
        for i,(p,q) in enumerate(zip(a,d)):
            v=self.forward(p,'cert'+str(i))
            checks.append(self.bit(v,q))
            self.reverse(p,v)
        return checks

    def run(self,kind):
        if kind!='stop':self.prepare()
        self.pulses=[self.fixed_vector(i) for i in ([cols(D[6],63)] if self.r==6 else [3,252])]
        V,ok=self.mount()
        self.checks=[ok]+[self.eq(v,p) for v,p in zip(V,self.sites)]
        self.cut('mount')
        result=None
        if kind=='setup':self.checks+=self.calibrate(V)
        elif kind!='stop':
            a=self.forward('ask','X')
            x=a
            if self.schedule=='parallel':z=self.forward('reader','Z')
            if self.schedule=='serial':
                x=self.project(a)
                self.reverse('ask',a)
            y=self.forward('arg','Y')
            q=self.corrected(V,x,y,'ask','arg')
            self.reverse('arg',y)
            if kind=='reuse':
                q2=self.forward(q,'Q')
                again=self.corrected(V,x,q2,'ask',q)
                self.reverse(q,q2)
                diag=self.corrected(V,x,x,'ask','ask')
                self.checks.extend([self.eq(q,again),self.eq('ask',diag)])
            if self.schedule!='serial':self.reverse('ask',a)
            if self.schedule!='parallel':z=self.forward('reader','Z')
            result=self.bit(z,q)
            self.reverse('reader',z)
        self.cut(kind)
        self.checks.extend(self.returns)
        admit=self.conj(*self.checks)
        packet=[admit] if result is None else [admit,self.conj(admit,result)]
        self.set(csv(packet),None,len(packet),'read packet')
        self.reply=[self.v[x] for x in packet]
        assert self.live==0
        self.cut('status')
        body=('\n'.join(self.src)+'\n').encode()
        raw=self.head+body
        total,peak,out=self.ledger()
        ops=dict(sorted(Counter(re.findall(r'(\w+)\(',body.decode())).items()))
        return raw,dict(n=self.r,variant=self.variant,kind=kind,schedule=self.schedule,
           direct=self.direct,turns=len(self.contacts),ops=ops,peak=peak,assigned=total,
           bytes=len(raw),statements=len(self.src),body=sha(body),output=out,
           aux=(self.n-self.r)*self.peak,ports=len(self.inputs),prepared=self.phases.get('actors',[1])[0]-1,
           lifts=len(self.lifts),produce=ops.get('produce',0))

