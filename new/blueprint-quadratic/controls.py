"""Post-run assertions, negative controls and a separately compiled learned module."""
from service import *
from fixtures import axes,dot
from emit import Machine
from collections import Counter
import re

class Learned(Machine):
    def predict(self,F):
        # Throw away every mounted name. Use only public basis pins and new inputs.
        names=self.axes+['ask','arg','reader']
        v=[self.v[p] for p in names]
        head=['model Learned {',' port '+csv(names),
              ' compare = '+csv(csv(self.b(x,y) for y in v) for x in v),'}']
        a,b,z=map(self.Dwire,['ask','arg','reader'])
        pins=[self.const(x) for x in F]
        def meet(x,y):
            return self.sum(*(self.choose(self.conj(self.bit(x,v),self.bit(y,v)),v) for v in pins))
        q=meet(a,b)
        divided=self.Dwire(q)
        twice=meet(a,divided)
        ok=self.eq(q,twice)
        self.set(csv([ok,self.bit(z,q)]),None,2,'read packet')
        self.reply=True
        body=('\n'.join(self.src)+'\n').encode()
        src=('\n'.join(head)+'\n').encode()+body
        assert not re.search(rb'\br[0-9]+|shadow',src)
        return src,dict(source=sha(src),body=sha(body),bits=self.ledger(),assignments=len(self.src),
                        ops=dict(sorted(Counter(re.findall(r'(\w+)\(',body.decode())).items())),
                        ports=len(names),turns=0,bytes=len(src),bodyBytes=len(body))

def main(exe,scratch,save):
    rows=[]
    def check(label,source,want):
        raw,m=source
        actual=execute(exe,scratch,raw)
        assert actual==want,(label,actual,want)
        # Only post-delivery audit programs have expected values.
        z=csv([0]*len(want))
        tail=' force('+z+',0,other(packet,'+csv(want)+'),0)\n'
        good=raw+('prove'+tail).encode()
        wrong=raw+('refute'+tail).encode()
        assert execute(exe,scratch,good)==execute(exe,scratch,wrong,2)==actual
        p=HERE/'native'/(label+'.obl')
        if save:p.write_bytes(good)
        assert p.read_bytes()==good
        rows.append(dict(name=label,answer=actual,audit=sha(good),inverted=sha(wrong),**m))
    traces=json.loads((HERE/'evidence/traces.json').read_bytes())
    for n in (6,8):
        q=(21,4,8)
        for u in (0,1):
            name='EU'[u]+str(n)
            F=frame(n,u)
            expected=[1,reference(F,*q)]
            for kind in ('setup','data','reuse','stop'):
                src=Rack(n,u,q).source(kind)
                assert src[0]==header(n,F,q)+template(n,kind)
                check(name+kind,src,[1] if kind in ('setup','stop') else expected)
            decoded=next(a['answer'] for a in traces if a['name']==name+'noisy')
            check(name+'predict',Learned(n,0,*q).predict(decoded),expected)
        for mode in ('skip','clone','late','move','both','cross','alias','hole','off','drift'):
            good=mode in ('move','both','drift')
            check('S'+str(n)+mode,Rack(n,1,q,mode).source('setup'),[int(good)])
        for mode in ('skip','clone','late','move','both'):
            check('D'+str(n)+mode,Rack(n,1,q,mode).source('data'),
                  expected if mode in ('move','both') else [0,0])
        # A route which changes after setup can evade those previous probes.
        for x in range(1,1<<n):
            a=(x,1,2)
            raw,m=Rack(n,1,a,'drift').source('data')
            val=execute(exe,scratch,raw)
            if val==[1,1^reference(F,*a)]:break
        else: raise AssertionError('drift witness')
        check('D'+str(n)+'drift',(raw,m),val)
        print('drift',n,a,'raw',val,'honest response',reference(F,*a))
    d=json.loads((HERE/'evidence/stochastic.json').read_bytes())
    q=(9,4,32)
    check('ThirdPredict',Learned(6,0,*q).predict(d['answer']),[1,reference(d['frame'],*q)])
    p=HERE/'evidence/controls.jsonl'
    out=''.join(map(dump,rows)).encode()
    if save:p.write_bytes(out)
    assert p.read_bytes()==out
    print(len(rows),'plain runs plus as many scored replays and isolated inversions')

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as w:
        main(sys.argv[1],Path(w)/'Test.obl','--record' in sys.argv)

