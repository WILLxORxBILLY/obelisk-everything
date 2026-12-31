"""Transport pilot, sealed scalar release and priced version taps in the historical language."""
from pathlib import Path
import os,sys,subprocess,json,tempfile
from functools import cache
from finite import cube
sys.path.insert(0,'source/blueprint-transport')
import machine as m
from source.codes import pack
class Job(m.Lift):
    # Capture the actual first displacements in the two-probe pilot.
    def visit(self,V,x,y,service=True):
        a=super().visit(V,x,y,service)
        if not service and not hasattr(self,'changes'):self.changes=a[0]
        return a
    def calibrate(self,V):
        self.pin=V[0]   # restored resident, internal to service. No public common atom.
        flags=super().calibrate(V)
        if self.capture:
            self.taps=[]
            for j,p in enumerate(self.axes):
                z=self.forward(p,'wire'+str(j))
                self.taps.append([self.bit(z,d) for d in self.changes])
                self.reverse(p,z)
        return flags
    def set(self,expr,value,w=None,name=None):
        if name=='read packet' and self.capture:
            admit=expr[1:-1]
            raw=[self.conj(admit,x) for row in zip(*self.taps) for x in row]
            expr=m.csv([admit]+raw);w=1+self.r**2
        return super().set(expr,value,w,name)
@cache
def compile_job(n,kind,mode='ok'):
    # Only dummy header and dummy installation for compilation.
    a=Job(n,0,(0,0,0),'five' if n==6 else 'eight','stagger',mode=mode,direct=True)
    a.capture=kind=='chart'
    raw,ledger=a.run('setup' if kind=='chart' else kind)
    body=raw[len(a.head):]
    assert ledger['body']==m.sha(body)
    if mode=='ok':
        p,k=(12,5) if n==6 else (32,4)
        assert ledger['turns']==p+(6*n+6*k+1 if kind=='data' else 12*n+2*(n+1)*k+2*n*k*(kind=='chart'))
    return a,body,ledger
def decode(vals,name,n):
    bits=vals[name]['answers']
    return m.cols(m.D[n]+([128,64,512,256] if n==6 else []),pack(bits[:n]+(bits[16:20] if n==6 else [])))
def call(path,F,q,kind,mode='ok',save=None):
    n=len(F);job,body,ledger=compile_job(n,kind,mode)
    raw=m.header(n,F,q)+body
    path.write_bytes(raw)
    if save:Path('native',save+'.obl').write_bytes(raw)
    d=json.loads(subprocess.check_output([os.environ['B'],'run',path]))['payload']
    assert d['input']['source_sha256']==m.sha(raw) and d['result']['all_satisfied']
    V=d['result']['values'];packet=V['packet']
    if mode=='ok':
        orig=dict(zip(['ask','arg','reader'],q))
        orig.update({p:1<<i for i,p in enumerate(job.axes)})
        for _,k,v,w in job.lifts:
            x=orig[k] if k in orig else decode(V,k,n)
            assert decode(V,w,n)==x
            assert decode(V,v,n)==m.cols(m.D[n],x)^(m.cols(m.F,x)<<6 if n==6 else 0)
        assert packet[0]==1
        if kind=='data':assert packet[1:]==[cube(F,*q)]
        if kind=='chart':assert packet[1:]==[(f>>j)&1 for f in F for j in range(n)]
    return dict(q=q,packet=packet,source=m.sha(raw),bytes=len(raw),turns=ledger['turns'],kind=kind)
def session(path,F,t,kind,label):
    n=len(F);log=[]
    def read(q,service):
        a=call(path,F,q,service,save=service+str(n) if label=='U' and t==2 and not any(b['kind']==service for b in log) else None)
        log.append(a)
        return a['packet'][1:]
    assert t<=2
    if kind!='chart':assert not read([0]*3,'setup')
    positions=[0,2][:t];pos=0
    with subprocess.Popen([sys.executable,'-B','receiver.py',str(n),str(t),kind],
            stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True) as proc:
        out=None
        for s in proc.stdout:
            if s.startswith('done '):
                out=json.loads(s[5:]);break
            if s.strip()=='chart':bits=read([0]*3,'chart')
            else:bits=read(list(map(int,s.split())),'data')
            seen=[v^int(pos+i in positions) for i,v in enumerate(bits)]
            log[-1]['seen']=seen;pos+=len(seen)
            print(pack(seen),file=proc.stdin,flush=True)
        assert proc.wait()==0 and out==sorted(F),(out,F)
    return dict(n=n,t=t,policy=kind,label=label,inputs=F,steps=log,observations=pos,
                turns=sum(a['turns'] for a in log),status=len(log),output=out)
def main():
    sessions=[];controls=[];ledger={}
    with tempfile.TemporaryDirectory() as p:
        path=Path(p)/'Service.obl'
        for n in (6,8):
            for kind in ('setup','data','chart'):ledger[kind+str(n)]=compile_job(n,kind)[2]
            E=m.frame(n,0);U=m.frame(n,1)
            # Orthogonal transvection after replacing the first four axes. Removes public pin 16.
            F=[a^(17 if (a&17).bit_count()%2 else 0) for a in U]
            assert 16 not in F
            for label,bank in [('E',E),('U',U),('W',F)]:
                for t in range(3):
                    for kind in (['all','chart','two'] if label!='W' else ['all','chart']):
                        sessions.append(session(path,bank,t,kind,label))
            for mode in ('skip','clone','late','move','drift','damage'):
                q=([2,2,2] if n==6 else [1,1,2]) if mode=='drift' else [1,1,1]
                a=call(path,U,q,'data',mode,mode+str(n))
                assert a['packet'][0]==int(mode in ('move','drift'))
                if mode=='drift':
                    assert a['packet'][1]!=cube(U,*a['q'])
                controls.append(dict(n=n,mode=mode,expected=cube(U,*a['q']),**a))
            print('native',n,[(a['policy'],a['t'],a['observations'],a['turns']) for a in sessions if a['n']==n and a['label']=='U'])
    print('sessions',len(sessions),'normal launches',sum(s['status'] for s in sessions),'saved controls',len(controls))
    Path('data/transport.json').write_text(json.dumps(dict(runs=sessions,controls=controls,ledger=ledger),indent=1)+'\n')
if __name__=='__main__':main()
