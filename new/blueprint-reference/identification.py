"""Recover a routing action after a single disclosed nonzero input/output pair.
Two fixed programs, one under a checked promise. No host decisions on answers."""
from issuer import *
import subprocess as sp
class Network:
    def __init__(self,data,x,a,b):
        self.lines=[header(data)]
        self.e=self.bind(self.add(*[f't{i}' for i in range(1,8)]))
        self.ef=self.bind(self.add(self.e,'p1'))
        self.blank=self.bind(self.add('p1','p1'))
        self.axes=[self.bind(self.clean('t'+str(1<<k))) for k in range(6)]
        self.i,self.a,self.b=[self.const(v) for v in (x,a,b)]
        self.calls=0
    def bind(self,v,key=None):
        k=key or 'ln'+str(len(self.lines))
        self.lines.append(k+' = '+v+'\n')
        return k
    def add(self,*v):
        if not v:return self.blank
        if len(v)==1:return v[0]
        k=len(v)//2
        return 'other('+self.add(*v[:k])+','+self.add(*v[k:])+')'
    def tr(self,u,v):return f'turn({u},{v})'
    def clean(self,t):return self.add(t,self.tr(self.ef,self.add(self.tr('p1',t),t)))
    def const(self,v):
        return self.bind(self.add(*(self.axes[k] if x else self.blank for k,x in enumerate(bits(v,6)))))
    def test(self,u,v):return self.add(self.tr(u,v),self.tr(self.add(u,self.e),v))
    def at(self,v,k):return self.test(self.axes[k^1],v)
    def mask(self,s,v):
        return self.add(self.tr(self.add('p1',v),s),s,self.tr(self.ef,s))
    def first(self,v):
        left=self.e
        p=[]
        for k in range(6):
            u=self.bind(self.mask(left,self.at(v,k)))
            p.append(u)
            left=self.bind(self.add(u,left))
        return p,left
    def send(self,v):
        # The only two actor references anywhere outside the input bindings.
        self.calls+=1
        return self.bind(self.tr(self.b,self.tr(self.a,v)),f'probe{self.calls}')
    def build(self,mode):
        x=self.i
        j=self.send(x)
        if mode=='One':
            d=self.bind(self.add(x,j))
            ind,empty=self.first(d)
            w=self.bind(self.add(*(self.mask(s,self.axes[k^1]) for k,s in enumerate(ind))))
            s=self.bind(self.add(self.send(w),w))
            q=self.bind(self.add(s,d))
            self.good=self.bind(self.add(self.e,empty,self.test(x,j)))
            # For d=0 and for nonorthogonal endpoints good=0.
            def apply(z,rev):
                u,v=(q,s) if rev else (s,q)
                return self.mask(self.good,self.tr(v,self.tr(u,z)))
        else:
            ind,empty=self.first(x)
            self.good=self.bind(self.add(self.e,empty))
            qs=[self.bind(self.add(self.axes[k],self.mask(ind[k],self.add(self.axes[0],self.axes[k])))) for k in range(1,6)]
            us=[self.send(q) for q in qs]
            def apply(z,rev):
                assert not rev
                c=self.bind(self.add(*(self.mask(ind[k],self.at(z,k)) for k in range(6))))
                u=self.bind(self.add(z,self.mask(c,x)))
                acc=[self.mask(c,j)]
                for k in range(1,6):
                    v=self.bind(self.add(self.at(u,k),self.mask(ind[k],self.at(u,0))))
                    acc.append(self.mask(v,us[k-1]))
                return self.mask(self.good,self.add(*acc))
        cut=len(self.lines)
        predictions=[self.bind(apply(self.clean(f't{i}'),False)) for i in range(1,64)]
        values=[x,j,self.good]+predictions
        if mode=='One':
            values+=[w,s,q]+[self.bind(apply(z,True)) for z in predictions]
        self.bind(predictions[9],'handle')
        self.lines.append(consumer.body())
        values+=['cbTag','cbReply','cbNext']
        assert all(not re.search(r'\b('+self.a+'|'+self.b+r')\b',line) for line in self.lines[cut:])
        self.lines.append('case predicted = ['+','.join(values)+']\n')
        for i,v in enumerate(['p1',self.e,*self.axes]):
            self.lines.append(f'read prediction{i} = compare({v},predicted)\n')
        return ''.join(self.lines).encode()
def test(exe,record):
    data=1+(1<<25)+(1<<9)
    for k,x,a,b in [('One',15,1,20),('Swap',15,20,1),('HitRefused',15,1,0),
                     ('EqualRefused',15,1,1),('Five',15,1,20),('Hit',8,4,0),('Equal',16,1,2)]:
        single=k in ['One','Swap','HitRefused','EqualRefused']
        g=Network(data,x,a,b)
        raw=g.build('One' if single else 'Five')
        path=ROOT/'native'/('Learn'+k+'.obl')
        if record:path.write_bytes(raw)
        assert path.read_bytes()==raw
        act=lambda i:turn(b,turn(a,i))
        j=act(x);d=j^x
        ok=not single or (j!=x and not hit(x,j))
        p=[act(i)*ok for i in range(1,64)]
        want=[x,j,64*ok]+p
        if single:
            w=axis(d);s=w^act(w)
            want+=[w,s,d^s]+[i*ok for i in range(1,64)]
        z=p[9];delta=64*(data>>(z-1)&1) if z else 0
        want+=[z^delta,delta,z^axis(z)]
        checks={'prediction'+str(n):[hit(u,v) for v in want] for n,u in enumerate([128,64,1,2,4,8,16,32])}
        checks['cbLive']=[int(i==z) for i in range(1,64)]
        for i in range(1,64):
            checks[f'cbAt{i}']=[int(v==z and i in (v,v^axis(v))) for v in range(1,64)]
        if exe!='-':
            r=sp.run([exe,'run',path],capture_output=True)
            assert r.returncode==0,(k,r.stderr[:220])
            out=json.loads(r.stdout)['payload']
            assert out['result']['all_satisfied'] and out['input']['source_sha256']==sha(raw)
            for key,w in checks.items():
                assert out['result']['values'][key]==w,(k,key)
        print(k,x,a,b,j,g.calls-1,z,len(raw),raw.count(b'turn('),raw.count(b'other('),sha(raw),sha(json.dumps(checks,sort_keys=True).encode()))
if __name__=='__main__':test(sys.argv[1],'--record' in sys.argv)
