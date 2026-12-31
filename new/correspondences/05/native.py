"""Generate native F18 calls in batches. The reader releases the observed bit list only."""
import tempfile,sys,subprocess,json,hashlib
from pathlib import Path
from random import Random
sys.path.insert(0,str(Path(__file__).resolve().parent))
from plant import *

class Device:
    def __init__(self,f,w=None,exe=None):
        self.r=len(f);self.exe=exe;self.calls=0;self.hash=hashlib.sha256()
        labels=[t+str(i) for t in ['p','a','b'] for i in range(self.r)]
        bank=axes(self.r)+f+(f if w is None else w)
        self.head='model Echo { port ['+','.join(labels)+'] compare = '+str([[dot(J(u),v) for u in bank] for v in bank])+' }'
    def program(self,qs):
        lines=[self.head];answers=[]
        def op(f,x,y):
            h='s'+str(len(lines))
            text=f'compare([{x}],[{y}])' if f=='compare' else f'{f}({x},{y})'
            lines.append(h+' = '+text)
            return h
        def prof(n):
            t=[f'p{i}' for i in bits(n)]
            return reduce(lambda x,y:op('other',x,y),t) if t else op('other','p0','p0')
        for x,y,z in qs:
            a,b,c=map(prof,[x,y,J(z)])
            acc=prof(0)
            for i in range(self.r):
                u=op('turn','a'+str(i),b)
                u=op('turn',a,u)
                u=op('turn','b'+str(i),u)
                acc=op('other',acc,op('other',u,b))
            answers.append(op('compare',c,acc))
        lines.append('read observed = ['+','.join(answers)+']')
        return '\n'.join(lines)+'\n'
    def execute(self,qs):
        res=[]
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/'Echo.obl'
            for j in range(0,len(qs),24):
                source=self.program(qs[j:j+24]).encode()
                p.write_bytes(source)
                run=subprocess.run([self.exe,'run',str(p)],capture_output=True)
                assert run.returncode==0,(run.stderr[:500],run.stdout[:500])
                r=json.loads(run.stdout)['payload']
                assert r['input']['source_sha256']==hashlib.sha256(source).hexdigest()
                obs=r['result']['values']['observed']
                self.hash.update(source);self.hash.update(bytes(obs))
                res+=obs
        self.calls+=len(qs)
        assert len(res)==len(qs)
        return res
    def port(self,paired):
        device=self
        class Port:
            def many(self,qs):
                raw=[];fix=[]
                for q in qs:
                    if paired:
                        t=(1<<device.r)-1;p,z=q;y=J(p)^t*dot(t,p)
                        raw.extend([(t,y,z),(0,y,z)])
                        fix.append(dot(z,t*dot(t,y)^p))
                    else:
                        p,h,z=q;x=J(p);y=J(h)
                        raw.append((x,y,z));fix.append(dot(z,x*dot(x,y)^p*dot(p,y)))
                ans=device.execute(raw)
                return [a^(ans[2*i]^ans[2*i+1] if paired else ans[i]) for i,a in enumerate(fix)]
        return Port()

def trial(exe,save=False):
    f=sorted(change(axes(6),15))
    dev=Device(f,exe=exe)
    noise=Faults('burst',Random(419))
    assert wiring(6,dev.port(True),noise,432)
    recovered=recover(6,dev.port(False),Random(0),noise,432)
    assert recovered==f
    print('native acquisition',recovered,dev.calls,'raw echoes',noise.log,dev.hash.hexdigest())
    bad=Device(f,f[1:]+f[:1],exe)
    assert not wiring(6,bad.port(True),noise,432)
    print('misrouted return rejected',bad.calls,bad.hash.hexdigest())
    result={'recovered':recovered,'raw':dev.calls,'sha256':dev.hash.hexdigest()}
    path=Path('native-frame.json')
    if save:path.write_text(json.dumps(result)+'\n')
    assert json.loads(path.read_text())==result

if __name__=='__main__':
    f=sorted(change(axes(6),15))
    example=Device(f).program([(J(1),J(2),4),(J(2),J(3),1)])
    if '--write' in sys.argv:Path('Echo.obl').write_text(example)
    assert Path('Echo.obl').read_text()==example
    print('Native program regenerated from public requests and the test installation')
    if len(sys.argv)>1:trial(sys.argv[1],'--write' in sys.argv)
