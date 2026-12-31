"""Only one XOR of terminal displacements reaches the tester per broadcast."""
from emit import *
PANELS={2:[1,2],6:[5,16,35],8:[246,131,233,185]}
class Last(Machine):
    def invoke(self):
        n=self.n;F=self.sites
        mode=self.mode[4:]
        checks=[];self.totals=[]
        for j,val in enumerate(PANELS[n]):
            y=self.const(val)
            ds=[];undo=[]
            for i,v in enumerate(F):
                a,p,w=v,self.t,v
                if i==0:
                    if mode=='badFirst':a=F[1]
                    if mode=='blankFirst':a=self.zero
                    if mode=='noMiddle':p=self.zero
                    if mode=='badLast':w=F[1]
                    if mode=='blankLast':w=self.zero
                if mode=='planeSwap':a=F[1-i];p=self.zero
                if mode=='permute':a=w=F[(i+1)%n]
                f=self.turn(a,y,'first')
                g=self.turn(p,f,'middle')
                h=self.turn(w,g,'last')
                ds.append(self.sum(h,g))
                undo.append((a,p,w,h))
            total=self.sum(*ds)
            self.totals.append(self.v[total])
            want=self.choose(self.bit(self.t,y),self.unit)
            checks.append(self.eq(total,want))
            self.cut('test'+str(j))
            for a,p,w,h in reversed(undo):
                for v in (w,p,a):h=self.turn(v,h,'reverse')
                self.vec(h,val)
            self.vec(total,self.v[total])
            self.cut('undo'+str(j))
        out=self.conj(*checks)
        self.checks=[self.v[q] for q in checks]
        self.scalar(out,int(mode in ['planeSwap','ok','permute']))
        self.reply=[self.v[out]]
        self.set(csv([out]),None,1,'read packet')
        self.cut('joint')
if __name__=='__main__':
    for n in [2,6,8]:
        for u in range(1+(n>2)):
            for mode in (['ok','planeSwap'] if n==2 else ['ok','permute','badFirst','blankFirst','noMiddle','badLast','blankLast']):
                m=Last(n,u,None,None,None,'bank'+mode)
                key='Last'+str(n)+'EU'[u]+mode
                rec=m.build(key,sys.argv[1],'--record' in sys.argv)
                rec.update(totals=m.totals,kind='terminal')
                print(json.dumps(rec,separators=(',',':')),flush=True)
