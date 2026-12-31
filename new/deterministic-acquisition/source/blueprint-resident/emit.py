"""Generate native straight-line jobs. Answers only enter the final audit."""
from checknative import *
from collections import Counter
from functools import reduce
from operator import xor
B={2:[2,1],6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def fold(a):return reduce(xor,a,0)
def csv(a):return '['+','.join(map(str,a))+']'
def cols(M,x):return fold(a for j,a in enumerate(M) if x>>j&1)
class Machine:
    def __init__(self,n,u,x,y,z,mode='ok',general=False):
        self.n=n;self.g=general;self.mode=mode;self.phases={}
        E=[1<<i for i in range(n)]
        self.F=F=([14,13,11,7]+E[4:]) if u else E
        self.L=lambda a:cols(B[n],a)
        self.b=lambda a,b:(self.L(a)&b).bit_count()%2
        self.inv=[next(x for x in range(1<<n) if self.L(x)==a) for a in E]
        self.D=lambda x:cols(self.inv,x)
        self.ones=(1<<n)-1; self.tv=self.D(self.ones)
        self.expected=lambda X,Y:fold(v for v in F if self.b(X,v)*self.b(Y,v))
        self.axes=['p'+str(i) for i in range(n)]
        self.sites=['r'+str(i) for i in range(n)] if n>2 else self.axes
        v=dict(zip(self.axes,E));v.update(zip(self.sites,F))
        if n>2 and mode not in ('survey','short') and not mode.startswith('bank'):v.update(ask=x,arg=y,reader=z,shadow=F[0])
        self.header=['model Aperture {',' port '+csv(v),
          ' compare = '+csv(csv(self.b(a,b) for b in v.values()) for a in v.values()),'}']
        self.v=v;self.width={a:0 for a in v};self.inputs=list(v)
        self.src=[];self.tests=[];self.last=0;self.samples={};self.contacts=[]
        self.zero=self.op('other','p0','p0',value=0)
        self.unit=self.const(self.ones)
        self.dual=[self.const(a) for a in self.inv]
        self.t=self.const(self.tv)
        self.pulses=[self.t] if n<8 else [self.const(3),self.const(252)]
        self.pin='p0' if n==2 else 'p4'
        self.cut('setup')
    def set(self,expr,value,w=None,name=None):
        name=name or 's'+str(len(self.src))
        assert name not in self.v
        self.src.append(name+' = '+expr); self.v[name]=value
        self.width[name]=self.n if w is None else w
        return name
    def op(self,f,*vs,value,w=None):return self.set(f+'('+','.join(vs)+')',value,w)
    def cut(self,key):
        a=self.src[self.last:];raw='\n'.join(a)+('\n' if a else '')
        self.phases[key]=[len(self.src),len(a),len(raw),dict(sorted(Counter(re.findall(r'(\w+)\(',raw)).items()))]
        self.last=len(self.src)
    def bit(self,x,y):return self.op('compare',csv([x]),csv([y]),value=self.b(self.v[x],self.v[y]),w=1)
    def sum(self,*xs):return reduce(lambda x,y:self.op('other',x,y,value=self.v[x]^self.v[y]),xs)
    def conj(self,*xs):return reduce(lambda x,y:self.op('change',x,y,value=self.v[x]&self.v[y],w=1),xs)
    def const(self,w):return self.sum(*(p for i,p in enumerate(self.axes) if w>>i&1)) if w else self.zero
    def choose(self,b,x):return self.op('read',csv([self.zero,x]),b,value=self.v[b]*self.v[x])
    def Dwire(self,x):
        # d_i=B^-1 e_i. Sum B(d_i,x) d_i=B^-1 x.
        return self.sum(*(self.choose(self.bit(d,x),d) for d in self.dual))
    def turn(self,a,x,kind='echo',dynamic=False):
        m=self.b(self.v[a],self.v[x]);v=self.v[x]^m*self.v[a]
        self.contacts.append((kind,m))
        if dynamic:
            pair=self.op('braid',a,x,value=v,w=2*self.n)
            return self.op('read',pair,'0',value=v)
        return self.op('turn',a,x,value=v)
    def eq(self,a,b):
        diff=self.sum(a,b)
        flags=[self.bit(q,diff) for q in self.axes]+['0']
        return self.op('covers',csv([0]*len(flags)),csv(flags),value=int(self.v[diff]==0),w=1)
    def vec(self,w,want):
        assert self.v[w]==want,(w,self.v[w],want)
        self.tests.append((w,None))
    def scalar(self,x,want=None):
        if want is not None:assert self.v[x]==want,(x,self.v[x],want)
        self.tests.append((x,1))
    def mount(self):
        armed=[];acks=[]
        def pulse(origin,back=False):
            q=origin
            for a in (self.pulses[::-1] if back else self.pulses):q=self.turn(a,q,'unarm' if back else 'arm')
            return q
        for i,site in enumerate(self.sites):
            at=self.mode if i==0 else 'ok'
            here='shadow' if at=='move' else site
            if at in ('skip','clone'):
                if at=='clone':self.vec(pulse(pulse('shadow'),True),self.v['shadow'])
                live=here
            else:live=pulse(here)
            if at=='late':live=pulse(live,True)
            ack=self.bit(here,live)
            actor=live if at in ('skip','clone','late') else pulse(live,True)
            self.vec(actor,self.F[i]);self.scalar(ack)
            acks.append(ack);armed.append(actor)
        ok=self.conj(*acks)
        self.scalar(ok,int(self.mode not in ['skip','clone','late']))
        self.cut('capture')
        return armed,ok
    def echo(self,actors,x,y,key,pilot=False):
        first=[];mid=[];last=[];result=[];undo=[];flags=[]
        for i,v in enumerate(actors):
            a=v;w=v;q=x
            if self.mode=='cross' and i<2:w=actors[i^1]
            if self.mode=='alias' and i==1:a=w=actors[0]
            if self.mode=='hole' and i==0:q=self.zero
            if self.mode=='off' and i==0:w=self.zero
            if self.mode=='both' and i==0:a=w='shadow'
            f=self.turn(a,y,'forward',True)
            m=self.turn(q,f,'forward',True)
            h=self.turn(w,m,'forward',True)
            first.append(self.sum(f,y));mid.append(self.bit(f,m))
            last.append(self.sum(h,m))
            result.append(self.sum(h,y))
            flags.append(''.join(str(t) for _,t in self.contacts[-3:]))
            undo.append((a,q,w,h))
        raw=self.sum(*result)
        out=raw if pilot else self.sum(self.sum(*first,*last),self.choose(self.bit(x,y),self.lx))
        self.samples[key]=[self.v[x],self.v[y],self.v[raw],None if pilot else self.v[out],flags]
        self.cut(key)
        for a,q,w,h in reversed(undo):
            for z in (w,q,a):h=self.turn(z,h,'reverse',True)
            self.vec(h,self.v[y])
        self.cut(key+'Undo')
        self.vec(raw,self.v[raw])
        return first,mid,last,out
    def pilot(self,V,ok):
        x=self.t if self.g else self.pin
        h='p0' if self.g else self.dual[0 if self.n==2 else 4]
        a=self.echo(V,x,self.t,'pilotA',True)
        b=self.echo(V,x,h,'pilotB',True)
        cover=self.eq(self.sum(*a[0]),self.unit)
        mid=self.conj(*(a if self.g else b)[1])
        end=self.conj(*(self.bit(self.Dwire(d),e) for d,e in zip(a[0],(b if self.g else a)[2])))
        legal=self.conj(ok,cover,mid,end)
        self.allow=self.set(legal,self.v[legal],1,'admitted')
        for f in [cover,mid,end]:self.scalar(f)
        self.scalar(self.allow,int(self.mode not in ('cross','alias','hole','off','skip','clone','late')))
        self.checks=[self.v[o] for o in [ok,cover,mid,end]]
        self.cut('admission')
    def invoke(self):
        V,ok=self.mount()
        self.pilot(V,ok)
        if self.mode=='stop':return
        n=self.n;x,y,z=('p0','p0','p1') if n==2 else ('ask','arg','reader')
        sums=[]
        for a in V:
            h=self.turn(a,x,'aggregate')
            sums.append(self.sum(h,x))
            self.vec(self.turn(a,h,'aggregateUndo'),self.v[x])
        self.lx=self.sum(*sums)
        self.vec(self.lx,self.L(self.v[x]))
        self.cut('aggregate')
        data=[]
        for k,label in enumerate(['query','reuse','diagonal']):
            arg=[y,None,x][k]
            if k==1:
                arg=self.Dwire(data[0])
                self.vec(arg,self.D(self.v[data[0]]))
                self.cut('transport')
            out=self.echo(V,x,arg,label)[-1]
            if self.v[self.allow]:self.vec(out,self.expected(self.v[x],self.v[arg]))
            else:self.vec(out,self.v[out])
            data.append(out)
        q,r,d=data
        reuse=self.eq(q,r);cal=self.eq(d,self.lx)
        coeff=self.bit(z,q)
        accept=self.conj(self.allow,reuse,cal)
        release=self.conj(accept,coeff)
        self.set(csv([accept,reuse,cal,release]),None,4,'read packet')
        self.scalar(reuse);self.scalar(cal);self.scalar(coeff);self.scalar(release)
        self.reply=[self.v[a] for a in [accept,reuse,cal,release]]
        assert self.reply[0]==self.v[self.allow]
        self.cut('release')
    def ledger(self):
        save='read packet' if hasattr(self,'reply') else 'admitted'
        uses={}
        for i,row in enumerate(self.src):
            expr=row.split(' = ')[1]
            for k in re.findall(r'\b\w+\b',expr):
                if k in self.width:uses[k]=i
        uses[save]=len(self.src)
        drops=Counter();peak=live=total=0
        for i,row in enumerate(self.src):
            k=row.split(' = ')[0];w=self.width[k];live+=w;total+=w
            drops[uses.get(k,i)]+=w
            peak=max(peak,live);live-=drops[i]
        assert live==self.width[save]
        return [total,peak,live]
    def build(self,label,exe,save):
        self.invoke()
        account=self.ledger()
        body='\n'.join(self.src)+'\n';released=len(self.src)
        bits=[]
        for w,bit in self.tests:
            if bit:bits.append(w)
            else:bits.extend(self.bit(p,w) for p in self.axes)
        expected=[self.v[a] for a in bits]
        self.cut('audit')
        full=self.header+self.src+['read observed = '+csv(bits),'prove force('+csv([0]*len(bits))+',0,other(observed,'+csv(expected)+'),0)']
        raw=('\n'.join(full)+'\n').encode()
        p=root/'native'/(label+'.obl')
        if save:p.write_bytes(raw)
        assert raw==p.read_bytes()
        turns={k:[len(t),sum(t)] for k in sorted(set(k for k,_ in self.contacts)) if (t:=[x for a,x in self.contacts if a==k])}
        return dict(name=label,n=self.n,ports=len(self.inputs),mode=self.mode,kind='general' if self.g else 'pin',source=sha(raw),bytes=len(raw),body=sha(body.encode()),bodyBytes=len(body),assignments=released,bits=account,receipt=self.checks,packet=getattr(self,'reply',None),samples=self.samples,turns=turns,phases=self.phases,observed=len(expected),flips=run(exe,raw,expected))
def fixtures():
    yield 'Plane',Machine(2,False,1,1,2,'plain')
    for n in [6,8]:
        for u in [False,True]:
            stem=('U' if u else 'E')+str(n)
            z=1 if n==6 else 64
            for m in ['ok','stop','skip','clone','late','move','cross','alias','off','hole','both']:
                yield stem+m.capitalize(),Machine(n,u,16,32,z,m)
            yield stem+'General',Machine(n,u,16,32,z,general=True)
            if n==6:
                for j,args in enumerate([(18,12,33),(12,32,16),(56,32,52),(58,12,33)]):
                    yield stem+'Probe'+str(j),Machine(n,u,*args)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    for name,m in fixtures():
        if len(sys.argv)>3 and name not in sys.argv[3:]:continue
        print(json.dumps(m.build(name,sys.argv[1],'--record' in sys.argv),separators=(',',':')),flush=True)
