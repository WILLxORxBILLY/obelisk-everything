"""Installed service. The controller sees only a reply line. No factor handles on its wire."""
import os,sys,hashlib,tempfile,subprocess,json,re
from pathlib import Path
from collections import Counter
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'blueprint-resident'))
from emit import Machine, csv, sha

class Rack(Machine):
    def __init__(self,n,u,xyz,mode='ok'):
        super().__init__(n,u,*xyz,mode)
        self.header[0]='model Installed {'
        self.original=self.v.copy()
        self.returns=[]

    def pass3(self,V,x,y,service=False):
        terms=[]; pending=[]
        for i,v in enumerate(V):
            a=w=v; p=x
            if i<2 and self.mode=='cross': w=V[i^1]
            if i==0 and self.mode=='off': w=self.zero
            if i==0 and self.mode=='hole': p=self.zero
            if i==0 and self.mode=='alias': a=w=V[1]
            if i==0 and self.mode=='both': a=w='shadow'
            if i==0 and self.mode=='drift' and service: a=V[1]
            f=self.turn(a,y,'first',True)
            m=self.turn(p,f,'middle',True)
            h=self.turn(w,m,'last',True)
            terms.append(self.sum(m,h))
            pending.append((a,p,w,h))
        total=self.sum(*terms)
        for a,p,w,h in reversed(pending):
            for b in (w,p,a): h=self.turn(b,h,'undo',True)
            self.returns.append(self.eq(h,y))
        return total

    def corrected(self,V,x,y,X,Y):
        z=self.pass3(V,x,y,True)
        return self.sum(z,Y,self.choose(self.bit(x,y),X))

    def source(self,kind,audit=False):
        V,ok=self.mount()
        # Check each returned profile against the incoming data. No hidden expected values.
        checks=[ok]+[self.eq(v,p) for v,p in zip(V,self.sites)]
        if kind=='setup':
            self.pilot(V,ok)
            checks.append(self.allow)
            # Pilot already reversed its echoes. Explicit in-program equality in echo below.
        elif kind=='stop':
            pass
        else:
            x,y,z=map(self.Dwire,['ask','arg','reader'])
            q=self.corrected(V,x,y,'ask','arg')
            result=self.bit(z,q)
            if kind=='reuse':
                again=self.corrected(V,x,self.Dwire(q),'ask',q)
                diag=self.corrected(V,x,x,'ask','ask')
                checks.extend([self.eq(q,again),self.eq('ask',diag)])
        checks.extend(self.returns)
        admit=self.conj(*checks)
        packet=[admit] if kind in ('stop','setup') else [admit,self.conj(admit,result)]
        self.set(csv(packet),None,len(packet),'read packet')
        self.reply=packet
        # A generic invariant, independent of the installation and answer.
        if audit:
            self.src+=['prove force([0,0],0,other(['+admit+',0],[1,0]),0)']
        body=('\n'.join(self.src)+'\n').encode()
        raw=('\n'.join(self.header)+'\n').encode()+body
        if audit:self.src.pop()
        ops=dict(sorted(Counter(re.findall(r'(\w+)\(', '\n'.join(self.src))).items()))
        return raw,dict(body=sha(body),bodyBytes=len(body),ports=len(self.inputs),bits=self.ledger(),
                       ops=ops,assignments=len(self.src),bytes=len(raw),
                       source=sha(raw),turns=len(self.contacts),active=sum(t for k,t in self.contacts))

    def echo(self,actors,x,y,key,pilot=False):
        # The inherited pilot takes the first and last signal changes for its tests.
        start=len(self.tests)
        out=super().echo(actors,x,y,key,pilot)
        for h,_ in self.tests[start:start+self.n]: self.returns.append(self.eq(h,y))
        return out

def execute(exe,path,raw,expect=0):
    path.write_bytes(raw)
    r=subprocess.run([exe,'run',str(path)],capture_output=True)
    if r.returncode!=expect:
        raise RuntimeError((r.returncode,r.stderr[:350],r.stdout[:400]))
    info=json.loads(r.stdout)['payload']
    assert info['input']['source_sha256']==sha(raw)
    obj=info['result']
    assert obj['all_satisfied']==(expect==0)
    return obj['values']['packet']

