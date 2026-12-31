"""Native tagged bank and metered stages."""
from pathlib import Path
from collections import Counter
from functools import reduce
import hashlib,json,re
HERE=Path(__file__).resolve().parent
B={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
PREP,ACTORS=[json.loads((HERE/'tables'/f'{k}.json').read_text()) for k in ('PREP','ACTORS')]
BITS=12
def sha(b):return hashlib.sha256(b).hexdigest()
def arr(a):return '['+','.join(map(str,a))+']'
def axes(n):return [1<<i for i in range(n)]
def frame(n,u=True):return ([14,13,11,7]+axes(n)[4:]) if u else axes(n)
def dot(a,b):return (a&b).bit_count()&1
def lin(cols,x):return reduce(int.__xor__,(z for i,z in enumerate(cols) if x>>i&1),0)
def ref(F,x,y,z):return sum(dot(x,a)*dot(y,a)*dot(z,a) for a in F)&1
def route(n,fault):
    events=[(i,i) for i in range(n)]
    if fault=='skip':events.pop()
    if fault=='miss':events[0]=(0,None)
    if fault=='copy':events[0]=(0,-1)
    if fault=='swap':events[:2]=[(0,1),(1,0)]
    if fault=='duplicate':events[-1]=(0,0)
    if fault=='extra':events.extend([(0,0)]*2)
    if fault=='wrap':events.extend([(0,0)]*4)
    if fault=='permutation':events.reverse()
    return events

class Bank:
    def __init__(self,n,F=None,quota_bits=BITS):
        self.bits=quota_bits
        self.n=n;self.F=F or frame(n);self.block=0
        self.kind='five' if n==6 else 'eight'
        self.w=10 if n==6 else 8
        self.dim=self.w+2*n
        self.pi=['p'+str(i) for i in range(self.w)]
        self.e=['tag'+str(i) for i in range(n)]
        self.f=['tap'+str(i) for i in range(n)]
        self.a=['root'+str(i) for i in range(n)]
        self.base=self.pi+[t for pair in zip(self.e,self.f) for t in pair]
        tags=[1<<(self.w+2*i) for i in range(n)]
        self.ports=self.base+self.a+['double']
        self.m=B[n]+([128,64,512,256] if n==6 else [])+[1<<(i^1) for i in range(self.w,self.dim)]
        self.pv=axes(self.dim)+[x^y for x,y in zip(self.F,tags)]+[1<<(self.w+1)]
        assert len(self.pv)==len(self.ports)<=64
        self.lines=[];self.width={p:0 for p in self.ports}
        self.fixed=dict(zip(axes(self.w),self.pi));self.contacts=0
        self.chunks=[];self.begin=0;self.lifts=0;self.active=0;self.high=0;self.reading=set()
    def head(self):
        table=arr(arr(dot(lin(self.m,a),b) for b in self.pv) for a in self.pv)
        return 'model Bank {\n port '+arr(self.ports)+'\n compare = '+table+'\n}\n'
    def put(self,rhs,width=1,name=None):
        s=name or 's'+str(len(self.lines))
        assert s not in self.width,s
        self.width[s]=width
        self.lines.append(s+' = '+rhs)
        return s
    def pair(self,k,a,b,w=1):return self.put(k+'('+a+','+b+')',w)
    def xor(self,*terms):return reduce(lambda a,b:self.pair('other',a,b,self.dim),terms)
    def add(self,*terms):return reduce(lambda a,b:self.pair('other',a,b),terms)
    def mul(self,*terms):return reduce(lambda a,b:self.pair('change',a,b),terms)
    def bit(self,x,y):return self.pair('compare',arr([x]),arr([y]))
    def inv(self,b):return self.add('1',b)
    def eq(self,x,y,scope=None):
        delta=self.xor(x,y)
        row=[self.bit(t,delta) for t in (scope or self.pi)]+['0']
        return self.pair('covers',arr(['0']*len(row)),arr(row))
    def turn(self,v,x):
        if v in self.reading or x in self.reading:
            u=self.pair('braid',v,x,2*self.dim)
            s=self.pair('read',u,'0',self.dim);self.reading.add(s);return s
        return self.pair('turn',v,x,self.dim)
    def const(self,v):
        if v not in self.fixed:self.fixed[v]=self.xor(*(p for i,p in enumerate(self.pi) if v>>i&1))
        return self.fixed[v]
    def mark(self,label):
        body=self.lines[self.begin:]
        ops=Counter(re.findall(r'([a-z]+)\(', '\n'.join(body)))
        work=('\n'.join(body)+'\n').encode()
        loc={r.split(' = ')[0]:i for i,r in enumerate(body)}
        ends=loc.copy()
        for i,r in enumerate(body):
            for k in re.findall(r'\b\w+\b',r.split(' = ')[1]):
                if k in loc:ends[k]=i
        drops=Counter();live=high=total=0
        for k,i in loc.items():
            w=self.width[k];total+=w;live+=w;high=max(high,live)
            drops[ends[k]]+=w;live-=drops[i]
        self.chunks.append(dict(phase=label,statements=len(body),ops=dict(ops),
             turns=ops['turn']+ops['braid'],sites=self.contacts,bytes=len(work),body=sha(work),
             peak=high,assigned=total,lifts=self.lifts,aux=self.high*(self.w-self.n)))
        self.contacts=self.lifts=self.high=0;self.begin=len(self.lines)
        assert self.active==0
    def mount(self,fault='',events=None,end=True):
        n=self.n
        continuing=hasattr(self,'roots')
        here=self.roots.copy() if continuing else self.f.copy()
        shadow=['double']+self.f[1:]
        if fault=='move':here[0]='double'
        start=here.copy();seen=['0']*n;checks=[];log=[];sticky='1'
        for request,j in (route(n,fault) if events is None else events):
            old=here.copy()
            if j is not None:
                k=j if j>=0 else -1-j
                vbank=here if j>=0 else shadow
                vbank[k]=self.turn(self.a[k],vbank[k])
                log.append((vbank,k))
            self.contacts+=1
            d=self.xor(old[request],here[request])
            ok=self.bit(self.f[request],d)
            sticky=self.mul(sticky,ok,self.inv(seen[request]))
            seen[request]=self.add(seen[request],ok)
        checks.extend([sticky,*seen,str(int(end))])
        bank=[self.xor(t,u,e) for t,u,e in zip(start,here,self.e)]
        # Last inverse on each actually delivered line supplies its next state.
        remaining=Counter(k for reg,k in log if reg is here)
        for reg,k in reversed(log):
            if reg is here:remaining[k]-=1
            if reg is here and not remaining[k]:
                name=('nextroot' if continuing else 'boundroot')+str(k)
                reg[k]=self.put('turn('+self.a[k]+','+reg[k]+')',self.dim,name)
            else:reg[k]=self.turn(self.a[k],reg[k])
        self.roots=here.copy()
        checks.extend(self.eq(s,v,self.base) for s,v in zip(start,here))
        if any(r is shadow for r,_ in log):checks.append(self.eq(shadow[0],'double',self.base))
        return bank,checks
    def lift(self,x):
        y=x
        for a in self.actor:y=self.turn(a,y)
        self.lifts+=1;self.active+=1;self.high=max(self.high,self.active)
        return y
    def undo(self,v,y,fault=False):
        z=self.project(y) if fault and self.n==6 else y
        for a in reversed(self.actor):z=self.turn(a,z)
        self.active-=1
        self.checks.append(self.eq(z,v))
    def project(self,x):
        if self.n==8:return x
        return self.xor(*(self.turn(self.const(k),x) for k in (64,128,448,704,960)))
    def pilots(self,fault):
        # The unit dual hits every odd column. A fixed chart pin hits the unit dual.
        t=self.const(15 if self.n==6 else 255)
        for j,v in enumerate(self.seal):
            first=self.seal[1] if j==0 and fault=='alias' else v
            last=self.seal[1] if j==0 and fault=='cross' else v
            actor=self.zero if j==0 and fault=='hole' else t
            for launch,y in enumerate([t,self.pi[0]]):
                a=self.turn(first,y);b=self.turn(actor,a);c=self.turn(last,b)
                if launch==0:
                    self.checks.extend([self.eq(self.xor(a,y),v),self.bit(a,b)])
                else:self.checks.append(self.eq(self.xor(b,c),v))
                for role in (last,actor,first):c=self.turn(role,c)
                self.checks.append(self.eq(c,y))
    def setup(self,fault='',events=None,end=True,paired=False):
        self.zero=self.put('other(p0,p0)',self.dim,'blank')
        self.fixed[0]=self.zero
        for i,j in PREP[self.kind]:self.fixed[i^j]=self.xor(self.fixed[i],self.fixed[j])
        self.actor=[self.fixed[k] for k in ACTORS[self.kind]]
        self.seal,self.checks=self.mount(fault,events,end)
        for v in self.seal:
            self.checks.extend(self.inv(self.bit(p,v)) for p in self.base[self.n:])
        self.dual=[];coords=[]
        for i,v in enumerate(self.seal):
            lifted=self.lift(v)
            self.dual.append(lifted)
            for j,t in enumerate([] if (paired or self.block) else self.seal[:i+1]):
                b=self.bit(lifted,t);self.checks.append(b if i==j else self.inv(b))
            if paired or self.block:coords.append([self.bit(lifted,p) for p in self.pi[:self.n]])
            self.undo(v,lifted)
        if paired:
            self.edges=[]
            for i in range(self.n):
                for j in range(self.n):
                    if i//2==j//2:want=coords[i&~1][(j&~1)+1]
                    else:want=coords[min(i//2,j//2)*2][max(i//2,j//2)*2]
                    if i==j:want=self.inv(want)
                    self.checks.append(self.inv(self.add(coords[i][j],want)))
            for i in range(0,self.n,2):
                for j in range(i+2,self.n,2):self.edges.append(coords[i][j])
        if self.block:
            # Demand the compiled sparsity pattern from the actual measurements.
            self.vars=[]
            for j,row in enumerate(coords):
                support=[i for i in range(self.n) if i//self.block==j//self.block]
                self.vars.append([(i,row[i]) for i in support])
                self.checks.extend(self.inv(row[i]) for i in range(self.n) if i not in support)
                for k in support:
                    if k<=j:
                        gram=self.add(*(self.mul(row[i],coords[k][i]) for i in support))
                        self.checks.append(gram if j==k else self.inv(gram))
        if not paired:self.pilots(fault)
        self.valid=self.put(self.mul(*self.checks),1,'sealed')
        self.mark('setup')
    def policy(self,q):
        self.put('sealed',1,'alive')
        self.put('1',1,'attached')
        for i in range(self.bits):self.put(str(int(i==0)),1,'left'+str(i))
        debt='1'
        for i in range(self.bits):
            c='left'+str(i)
            self.put(self.add(c,debt),1,'debit'+str(i))
            debt=self.mul(self.inv(c),debt)
        self.allow=self.put(self.mul('alive','attached',self.inv(debt)),1,'permit')
        self.mark('authorize')
        if self.block:
            self.bits3=[[self.put(str((v>>i)&1),1,label+'feed'+str(i)) for i in range(self.n)] for label,v in zip('xyz',q)]
            self.mark('load')
            return
        self.inputs=[]
        for mask,value in zip('xyz',q):
            pins=[self.put(p if value>>i&1 else self.zero,self.dim,mask+'rail'+str(i))
                  for i,p in enumerate(self.pi[:self.n])]
            self.inputs.append(self.xor(*pins))
        self.mark('load')
    def scalar(self,V,sched,damage=False):
        xyz=self.inputs
        if sched=='dual':
            bits=[[self.bit(v,q) for v in self.dual] for q in xyz]
        else:
            bits=[];pending=[]
            limit=dict(parallel=3,stagger=2,serial=1)[sched]
            for x in xyz:
                y=self.lift(x);pending.append((x,y))
                bits.append([self.bit(v,y) for v in V])
                if len(pending)==limit:
                    for p,r in reversed(pending):self.undo(p,r,damage and p==xyz[0])
                    pending=[]
            for p,r in reversed(pending):self.undo(p,r,damage and p==xyz[0])
        return self.add(*(self.mul(*t) for t in zip(*bits)))
    def echo(self,V,sched,reuse,damage=False):
        X,Y,Z=self.inputs
        def visit(x,y,original,trace=False):
            terms=[]
            for v in V:
                f=self.turn(v,y);m=self.turn(x,f);h=self.turn(v,m)
                if trace:self.trace.append(self.bit(f,m))
                terms.append(self.xor(m,h))
                for a in (v,x,v):h=self.turn(a,h)
                self.checks.append(self.eq(h,y))
            R=self.xor(*terms)
            if sched=='serial' and self.n==6:
                t=self.pair('read',arr([self.zero,X]),self.bit(x,y),self.dim)
                out=self.xor(R,original,t);self.reading.add(out)
                return out
            return self.xor(R,self.turn(X,original))
        x0=self.lift(X);x=x0
        if sched=='parallel':z=self.lift(Z)
        if sched=='serial' and self.n==6:
            x=self.project(x0);self.undo(X,x0,damage)
        y=self.lift(Y)
        Q=visit(x,y,Y,self.diagnostic)
        self.undo(Y,y)
        if reuse:
            r=self.lift(Q);u=visit(x,r,Q)
            self.undo(Q,r)
            v=visit(x,x,X)
            self.checks.extend([self.eq(u,Q),self.eq(v,X)])
        if sched!='serial' or self.n!=6:self.undo(X,x0,damage)
        if sched!='parallel':z=self.lift(Z)
        answer=self.bit(z,Q)
        self.undo(Z,z)
        return answer
    def emit(self,mode='Sealed',sched='dual',job='data',q=(21,4,8),fault='',setup='',events=None,end=True,diagnostic=False):
        if mode=='Block':self.block=6 if self.n==6 else 4
        self.setup(setup,events,end,mode=='Panel')
        self.policy(q)
        self.trace=[];self.checks=[self.allow];self.diagnostic=diagnostic
        V=self.seal
        if mode in ('Fresh','Live','Strict'):
            V,checks=self.mount(fault)
            self.checks.extend(checks)
            self.checks.extend(self.eq(a,b,self.base) for a,b in zip(V,self.seal))
        if mode=='Strict':
            checked=[]
            pulses=[self.const(v) for v in ([15] if self.n==6 else [3,252])]
            for item in V:
                a=item
                for p in pulses:a=self.turn(p,a)
                self.checks.append(self.bit(item,a))
                for p in pulses[::-1]:a=self.turn(p,a)
                self.checks.append(self.eq(item,a))
                checked.append(a)
            V=checked
        if mode=='Block':
            terms=[]
            for support in self.vars:
                parts=[self.add(*(self.mul(row[i],w) for i,w in support)) for row in self.bits3]
                terms.append(self.mul(*parts))
            result=[self.add(*terms)]
        elif mode=='Panel':
            result=self.edges
        elif mode=='Origin':
            x=self.const(7);y=self.turn(V[5],x)
            ds=[];cs=[]
            for v in V:
                t=self.turn(v,x);d=self.xor(t,x);h=self.turn(d,y)
                ds.append(d);cs.append(self.xor(h,y))
                self.checks.extend([self.eq(self.turn(d,h),y),self.eq(self.turn(v,t),x)])
            self.checks.append(self.eq(self.turn(V[5],y),x))
            result=[self.bit(self.xor(*ds),self.xor(*cs))]
        elif mode in ('Live','Strict') or job in ('reuse','echo'):
            result=[self.echo(V,sched,job=='reuse',fault=='damage')]
        else:
            result=[self.scalar(V,'serial' if mode=='Fresh' else sched,fault=='damage')]
        self.put(self.mul(*self.checks),1,'accepted')
        payload=[self.mul('accepted',b) for b in result]
        self.put(arr(['accepted']+payload),1+len(payload),'read packet')
        if diagnostic:self.put(arr(self.trace),len(self.trace),'read hidden')
        self.mark('service')
        self.put(self.mul('accepted','0'),1,'retired')
        self.mark('close')
        raw=(self.head()+'\n'.join(self.lines)+'\n').encode()
        return raw,dict(n=self.n,mode=mode,schedule=sched,job=job,commands=list(q),ports=len(self.ports),
             width=self.dim,headerBytes=len(self.head()),source=sha(raw),phases=self.chunks,bytes=len(raw))
