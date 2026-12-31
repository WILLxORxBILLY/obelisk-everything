"""Compile one value-oblivious reversible word. No profile or data-dependent branching."""
import json
from pathlib import Path
from collections import Counter
from functools import reduce
from operator import xor
from itertools import product
def total(s):return reduce(xor,s,0)
def axes(n):return [1<<i for i in range(n)]
def dot(x,y):return (x&y).bit_count()&1
def linear(C,x):return total(u for i,u in enumerate(C) if x>>i&1)
J=[36,20,11,4,2,1,128,64,512,256]
B=[linear(J,x) for x in range(1024)]
def pair(x,y):return dot(B[x],y)
def turn(x,y):return y^x*pair(x,y)
E=axes(6)
U=[14,13,11,7,16,32]
A=[140,538,553,708,884]
PREP=[(8,512),(4,512),(128,516),(520,644),(2,520),(522,16),(1,520),(521,32),(64,644),(256,516),(772,64),(836,32),(868,16)]
PANEL='TY HT LY LT LH CY CH CL SY SH SC yY yC'.split()
ORI=[(62,58),(10,10),(18,18),(18,34),(38,10),(4,14)]
ANCHORS=sorted({p for p,q in ORI})
CODES=['0111111001100','0101110101000']
trace=list(map(int,json.load(open('peer/words.json'))['trace']))
WINDOW={sum(trace[(i+j)%512]<<j for j in range(9)):trace[(i+10)%512]for i in range(512)}
assert len(WINDOW)==512
def coefficients():
    a=[WINDOW[i] for i in range(512)]
    for m in axes(9):
        for i in range(512):
            if i&m:a[i]^=a[i^m]
    return a
def ingress(raw):
    w=raw.bit_count()%2+((raw&63)<<1)+((raw>>10)<<7)
    return sum((w>>j&1)<<i for i,j in enumerate([0,4,2,8,6]))+32*WINDOW[w]
def member(F,x,y):return total(v for v in F if dot(x,v)*dot(y,v))
class Tape:
    # A command XORs one source into the destination, optionally enabled by a
    # comparison. The self-same update is its inverse on this placement.
    def __init__(self):
        self.names=['targetp','striker','seventh']+['anchor'+str(i) for i in ANCHORS]+['aux'+str(i)for i in range(4)]+['leaf'+str(i)for i in range(12)]+['dock'+str(j)+'r'+str(i)for j in range(6)for i in range(6)]
        self.boot=len(self.names)+1
        self.x=1
        self.width=self.boot;self.ops=[];self.phases={};self.taps={};self.views={};self.returns=[]
        self.key=2
        self.record=[self.new() for _ in range(8)]
        self.base=self.width
    def slot(self,name):return self.names.index(name)+1
    def new(self,*src):
        t=self.width;self.width+=1
        for s in src:self.add(t,s)
        return t
    def add(self,d,s):self.ops.append(('X',d,s))
    def act(self,d,s):self.ops.append(('T',d,s))
    def sense(self,d,u,v,w):self.ops.append(('C',d,u,v,w))
    def check(self,u,v):
        d=self.new();self.sense(d,u,v,self.key);return d
    def gate(self,b,z):
        t=self.new();self.sense(t,self.x,b,z);return t
    def conj(self,*flags):
        return reduce(self.gate,flags)
    def neg(self,b):return self.new(self.key,b)
    def stop(self,phase,**kw):
        self.phases[phase]=len(self.ops)
        for k,value in kw.items():self.taps[k]=(len(self.ops),value if isinstance(value,list) else [value])
    def sample(self,k,fields):
        self.views[len(self.ops)]=(k,fields)
    def delta(self,u,v):
        d=self.new(v);self.act(d,u);self.add(d,v)
        return d
    def pool(self,u,w=None,both=False):
        f=self.new();t=self.new() if w is not None else None
        for v in self.res:
            h=self.delta(v,u)
            if w is None or both:self.add(f,h)
            if w is not None:self.add(t,self.delta(h,w))
        return (f,t) if both else (f if w is None else t)
    def cv(self,v):
        if v not in self.axes:self.axes[v]=self.new(*(self.axes[m]for m in axes(10)if v&m))
        return self.axes[v]
    def combine(self,p,x):
        return self.new(*(t for i,t in enumerate(p) if x>>i&1))
    def certify(self):
        # Each arrival is an independent aperture, with at most one exclusive
        # attached output. Six blank roots. The mandatory seventh passage is
        # directed to a distinct target at the observation boundary.
        self.res=[self.new()for _ in E]
        for j in range(6):
            for i in range(6):self.add(self.res[i],self.slot('dock'+str(j)+'r'+str(i)))
        overflow=self.delta(3,self.x)
        self.stop('Boundary',residents=self.res,overflow=overflow)
        y=self.new(self.x);self.act(y,2)
        self.key=self.new(y,self.x)
        self.stop('Mark',prior=self.x,after=y,key=self.key)
        S,C=self.pool(self.x,y,True)
        L=self.pool(y);H=self.pool(S);T=self.pool(L)
        Y=self.pool(T,H)
        r=[self.x,y,S,C,L,H,T,Y]
        self.stop('Feedback',signals=r)
        v=dict(zip('xySCLHTY',r))
        checks=[self.check(v[a],v[b])for a,b in PANEL]
        # SC=1 selects E. At each other differing position the bit must
        # equal SC or its inverse. All tests are actually measured.
        ebit=checks[10];ubit=self.neg(ebit)
        tests=[self.neg(overflow)]
        for i,z in enumerate(checks):
            if i==10:continue
            exp=self.key if CODES[0][i]=='1' else 0
            if CODES[0][i]!=CODES[1][i]:exp=ebit if exp else ubit
            tests.append(self.new(z,exp,self.key))
        rel=self.conj(*tests)
        self.stop('Relative',gram=checks,relative=rel,selector=ebit)
        g=[self.x,y,S,L,H,T]
        self.axes={0:0,**{a:self.combine(g,m) for a,m in zip(E,[12,62,51,39,18,3])}}
        for i in range(4):self.axes[64<<i]=self.slot('aux'+str(i))
        o=[self.check(self.slot('anchor'+str(p)),self.cv(q))for p,q in ORI]
        valid=self.conj(rel,*(z if pair(p,q) else self.neg(z)for z,(p,q) in zip(o,ORI)))
        # First frame and second frame are generated from the live selector.
        shift=self.gate(ubit,self.cv(15))
        self.F=[self.new(self.cv(a),shift) if a<16 else self.cv(a)for a in E]
        self.stop('Orientation',axes=[self.cv(a) for a in E],cross=o,verified=valid,compiled=self.F)
        self.author=valid;self.bank=ubit
        self.y=y;self.S=S;self.guards=[]
    def prepare(self):
        for a,b in PREP:
            if a^b not in self.axes:self.axes[a^b]=self.new(self.cv(a),self.cv(b))
        self.actors=[self.cv(v)for v in A]
        self.stop('Transport actors',actors=self.actors)
    def source(self):
        raw=[self.slot('leaf'+str(i))for i in range(12)]
        w=[self.new(*raw)]+raw[:6]+raw[10:]
        def mono(bits):
            d={0:self.key}
            for i in range(1,1<<len(bits)):
                l=i&-i
                d[i]=bits[l.bit_length()-1] if i==l else self.gate(d[i^l],d[l])
            return d
        l,h=mono(w[:4]),mono(w[4:])
        a=coefficients()
        taps=[]
        for i in l:
            support=[h[j]for j in h if a[16*j+i]]
            if not support:continue
            z=self.new(*support)
            taps.append(z if not i else self.gate(z,l[i]))
        last=self.new(*taps)
        xbits=[w[i] for i in [0,4,2,8,6]]+[last]
        # Input is twelve active leaves, never the six-bit answer or phase.
        x=self.new(*(self.gate(t,self.cv(a)) for t,a in zip(xbits,E)))
        self.stop('Leaf preparation',window=w,tapped=xbits,rawX=x)
        return x
    def walk(self,p,d,back=False):
        chart=list(self.actors)
        if self.mode==('undo' if back else 'forward'):
            chart[0],chart[1]=chart[1],chart[0]
        for i in (range(4,-1,-1) if back else range(5)):
            probe={(0,self.a):2,(1,self.b):7,(2,self.a):19,(3,self.a):21}.get((i,d))
            if probe:pre=self.new(p)
            self.act(p,chart[i])
            if probe:
                self.add(pre,p)
                self.order[back][i]=self.check(self.cv(probe),pre)
    def lift(self,d):
        p=self.new(d)
        self.walk(p,d)
        return p
    def equal(self,u,v,dim):
        err=self.new(u,v)
        return self.conj(*(self.neg(self.check(self.cv(a),err))for a in axes(dim)))
    def back(self,z,t,erase=False):
        ret=self.new(z)
        if erase:
            # Deliberate unwiring: project the copy on the path to the inverse.
            # The original remains private for the outer chronological cleanup.
            for i in range(4):
                self.sense(ret,self.cv(64<<(i^1)),z,self.cv(64<<i))
        self.walk(ret,t,True)
        self.returns.append(self.equal(ret,t,10))
        return ret
    def echo(self,F,x,y,X,Y):
        # Actual chronological lane operations on the same target,
        # with a displacement accumulator across the last turn.
        s=self.new()
        for v in F:
            t=self.new(y)
            self.act(t,v);self.act(t,x)
            self.add(s,t);self.act(t,v);self.add(s,t)
            self.act(t,v);self.act(t,x);self.act(t,v)
            self.add(t,y)
        correction=self.new(Y);self.act(correction,X);self.add(s,correction)
        return s
    def guarded(self,x,y,X,Y):
        # Optional injection alters the live operands at the packet call.
        # The split control changes them after the sample, breaking epoch lock.
        def toggle():
            for v in self.res[:4]:self.add(v,self.cv(15))
        drift=len(self.guards)==1
        if drift and self.mode=='switch':toggle()
        # Only C must be recalculated. S is common in the two-frame class.
        c=self.new()
        for v in self.res:
            f=self.new()
            self.sense(f,v,self.x,v)
            self.sense(c,f,self.y,f)
        self.guards.append(self.new(self.check(self.S,c),self.bank))
        if drift and self.mode=='split':toggle()
        ans=self.echo(self.res,x,y,X,Y)
        if drift and self.mode in ('switch','split'):toggle()
        return ans
    def tag(self,x):
        return [self.check(self.cv(64<<(i^1)),x)for i in range(4)]
    def program(self,mode='clean'):
        self.certify();self.prepare()
        raw=self.source()
        # Scope all launches to the admission bit. On refusal a fixed dummy
        # trajectory executes. No positive response can be inferred from it.
        ask=lambda z:self.gate(self.author,z)
        X=ask(raw);Y=ask(self.cv(63))
        a=ask(self.cv(1));b=ask(self.cv(2));z=ask(self.cv(4))
        self.mode=mode;self.a=a;self.b=b;self.order=[[None]*4,[None]*4]
        la=self.lift(a);lb=self.lift(b);lz=self.lift(z)
        test=self.echo(self.res,la,lb,a,b)
        comp=self.echo(self.F,la,lb,a,b)
        flag=self.check(lz,test)
        self.back(lz,z);self.back(lb,b)
        lr=self.lift(test)
        again=self.guarded(la,lr,a,test)
        self.back(lr,test);self.back(la,a)
        testOK=self.conj(self.equal(test,comp,6),self.equal(test,again,6),
                         self.neg(self.new(flag,self.bank)),*self.order[0],*self.order[1])
        self.stop('Nonunit challenge',nonunit=[test,comp,again],probe=flag,order=self.order[0]+self.order[1])
        x=self.lift(X);y=self.lift(Y)
        fx=self.tag(x)
        self.stop('Live lift',liftX=x,liftY=y,tag=fx)
        Q=self.guarded(x,y,X,Y)
        self.back(y,Y)
        self.stop('Packet product',product=Q)
        lq=self.lift(Q)
        QQ=self.guarded(x,lq,X,Q)
        self.back(lq,Q)
        self.stop('Reapply',second=QQ)
        recovery=self.back(x,X,mode=='damage')
        self.stop('Return',restored=recovery)
        answers=[]
        for w in (1,40):
            t=ask(self.cv(w));j=self.lift(t)
            answers.append(self.check(j,Q));self.back(j,t)
        ok=self.conj(self.author,testOK,self.equal(Q,X,6),self.equal(QQ,Q,6),*self.returns,*self.guards)
        self.stop('Readers',tests=self.returns,local=self.guards,status=ok,replies=answers)
        # Deliberately hold the pre-erase tag privately in the control, too.
        # On refusal only status is contractual, no valid downstream right.
        payload=[ok]+[self.gate(ok,z)for z in answers]+[self.gate(ok,self.bank)]+fx
        self.stop('Assemble')
        self.work=list(self.ops)
        for d,s in zip(self.record,payload):self.add(d,s)
        self.stop('Copy')
        self.ops.extend(self.work[::-1])
        self.stop('First rollback',release=self.record)
        self.sample('sealed',self.record)
        self.first=list(self.ops)
        # Only eight retained wires. A source-off consumer. Decode as profiles
        # of 0 or the hit difference. It may issue any new linear reader.
        status,h,k,bank,i,j,l,m=self.record
        self.key=2
        a4=self.new(k,l);a3=self.new(m,a4)
        rb=[h,self.new(h,i),j,l,a3,a4]
        bits=[self.gate(status,t)for t in rb]
        slide=self.new(*(bits[q]for q in (0,1,4,5)))
        self.stop('Record only',decoded=bits,slide=slide)
        self.sample('later',bits+[slide,bank])
        tail=self.ops[len(self.first):]
        assert all(min(op[1:])>0 and all(s in (1,2) or s in self.record or s>=self.base for s in op[1:])for op in tail)
        self.ops+=tail[::-1]
        self.stop('Retract read')
        self.ops+=self.first[::-1]
        self.stop('Full inverse')
        self.sample('blank',self.record)
        assert self.ops==self.ops[::-1]
        for op in self.ops:assert op[1]>=self.boot and op[1] not in op[2:]
        return self
    def ports(self,F,raw,overflow=False):
        assert len(F)<=6
        return [7,32,32*int(overflow)]+ANCHORS+axes(10)[6:]+[32*(raw>>i&1)for i in range(12)]+[
            (F[j] if i==j and j<len(F)else 0)for j in range(6)for i in range(6)]
    def simulate(self,ports,history=False):
        boot=[0]+ports+[0]*(self.width-self.boot)
        state=boot[:];log=[];sample={};cuts={};stats={};taps={};actors=set();trace=[]
        for k,(p,v) in self.taps.items():taps.setdefault(p,[]).append((k,v))
        events={v:k for k,v in self.phases.items()}
        live=0;peak=0;chg=0;by=Counter()
        for pc,op in enumerate(self.ops,1):
            kind,d,u,*r=op
            t=state[d];a=state[u];p=a
            if kind=='T':
                p=t^turn(a,t);actors.add(a)
            if kind=='C':
                p=pair(a,state[r[0]])*state[r[1]]
            state[d]^=p
            if history:
                by[kind]+=1
                live+=int(state[d]!=0)-int(t!=0);peak=max(peak,live);chg+=bool(p)
                log.append(state[d]);trace.append([d,t,state[d]])
            if pc in events:
                for k,v in taps.get(pc,[]):cuts[k]=[state[z]for z in v]
                if history:stats[events[pc]]=[pc,by['T'],by['C'],chg,live]
            if pc in self.views:
                key,v=self.views[pc]
                sample[key]=[state[z]for z in v]
                level=self.base if key=='sealed' else self.width
                if key=='sealed':assert not any(state[level:])
        assert state==boot
        return dict(cuts=cuts,samples=sample,ledger=stats,log=log,trace=trace,restored=state,
                    alphabet=len(set(log+boot)),peak=peak,actors=len(actors))
    def render(self):
        # SSA names describe versions of a predeclared target register.
        names=['nilp']+self.names+['nilp']*(self.width-self.boot)
        src=['nilp = other(targetp,targetp)'];audit=[]
        observed={}
        dyn=set()
        for pc,op in enumerate(self.ops,1):
            kind,d,s,*r=op
            z='v'+str(pc)
            if kind=='C':
                t='c'+str(pc);u='a'+str(pc)
                src.append(f'{t} = compare([{names[s]}],[{names[r[0]]}])')
                src.append(f'{u} = read([nilp,{names[r[1]]}],{t})')
                src.append(f'{z} = other({u},{names[d]})')
                dyn.add(d)
            elif kind=='T' and (s in dyn or d in dyn):
                src.append(f't{pc} = braid({names[s]},{names[d]})')
                src.append(f'{z} = read(t{pc},0)')
                dyn.add(d)
            else:
                if s in dyn:dyn.add(d)
                src.append(z+' = '+('turn' if kind=='T' else 'other')+'('+names[s]+','+names[d]+')')
            names[d]=z;audit.append(z)
            if pc in self.views:
                key,v=self.views[pc]
                src.extend(['case set'+key+' = '+csv([names[z] for z in v]),
                            'read '+key+' = compare(targetp,set'+key+')'])
                if key=='sealed':
                    src.extend(['case outcome = ['+names[v[0]]+']','read passbit = compare(targetp,outcome)'])
            for k,(pos,v) in self.taps.items():
                if pc==pos:observed[k]=[names[q] for q in v]
        self.trail=audit+names
        self.observe=observed
        return '\n'.join(src)+'\n'
def csv(seq):return '['+','.join(map(str,seq))+']'
