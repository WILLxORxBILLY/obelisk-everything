"""Compiled common last-difference receiver. No other per-lane read enters the logic."""
from terminal import *
class Bus(Machine):
    def linear(self,x):
        # In these public charts the known operator has columns B e_i.
        return self.sum(*(self.choose(self.bit(p,x),p) for p in self.axes))
    def send(self,key,x,y,service=False):
        terms=[];undo=[];flags=[]
        for i,f in enumerate(self.sites):
            a,r,w=f,x,f
            if not i:
                if self.mode=='borrow':a=w='shadow'
                if self.mode=='displace' or (self.mode=='drift' and service):a=self.sites[1]
                if self.mode=='gap':r=self.zero
            v=self.turn(a,y,'first',True)
            m=self.turn(r,v,'middle',True)
            z=self.turn(w,m,'last',True)
            terms.append(self.sum(m,z))
            undo.append((a,r,w,z))
            flags.append(''.join(str(h) for _,h in self.contacts[-3:]))
        total=self.sum(*terms)
        self.cut(key)
        for a,r,w,z in reversed(undo):
            for actor in (w,r,a):z=self.turn(actor,z,'reverse',True)
            self.vec(z,self.v[y])
        self.vec(total,self.v[total])
        self.cut(key+'Undo')
        self.samples[key]=[self.v[x],self.v[y],self.v[total],None,flags]
        return total
    def invoke(self):
        tests=[]
        for i,v in enumerate(PANELS[self.n]):
            y=self.const(v)
            seen=self.send('test'+str(i),self.t,y)
            tests.append(self.eq(seen,self.choose(self.bit(self.t,y),self.unit)))
            self.cut('compare'+str(i))
        ok=self.conj(*tests)
        self.checks=[self.v[k] for k in tests]
        ok=self.set(ok,self.v[ok],1,'admitted')
        self.scalar(ok,int(self.mode not in ['displace','gap']))
        self.cut('admission')
        if self.mode=='stop':return
        x='ask';lx=self.linear(x)
        terms=[]
        for key in ['query','again','diagonal']:
            y='arg' if key=='query' else x if key=='diagonal' else self.Dwire(terms[0])
            self.cut('input'+key)
            total=self.send(key,x,y,True)
            out=self.sum(total,self.linear(y),self.choose(self.bit(x,y),lx))
            if self.mode in ['ok','borrow']:self.vec(out,self.expected(self.v[x],self.v[y]))
            else:self.vec(out,self.v[out])
            terms.append(out)
            self.samples[key][3]=self.v[out]
            self.cut('decode'+key)
        q,r,d=terms
        cal=self.eq(lx,d);reuse=self.eq(q,r)
        # Decision on the declared stable installation. Extra tests are diagnostic.
        admit=self.conj(ok,reuse,cal)
        result=self.conj(admit,self.bit('reader',q))
        signals=[admit,result]
        self.set(csv(signals),None,2,'read packet')
        for a in [*signals,reuse,cal]:self.scalar(a)
        self.reply=[self.v[k] for k in signals]
        self.cut('release')
if __name__=='__main__':
    for n in [6,8]:
        for u in range(2):
            for mode in ['ok','stop','borrow','displace','gap','drift']:
                m=Bus(n,u,16,32,1 if n==6 else 64,mode)
                label='Bus'+str(n)+'EU'[u]+mode
                rec=m.build(label,sys.argv[1],'--record' in sys.argv)
                rec['kind']='bus'
                print(json.dumps(rec,separators=(',',':')),flush=True)
