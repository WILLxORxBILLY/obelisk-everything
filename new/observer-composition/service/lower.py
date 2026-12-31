"""Reversible lowering of grouped capture into Blueprint 14's actual circuit.
The recipient and the second call use the peer's unchanged protocol.
"""
import sys,json,os,struct,base64
from pathlib import Path
sys.path.insert(0,str(Path('peer').resolve()))
import machine as m
import native as n
from capture.rank import P,decode
class Grouped(m.Circuit):
    compact=False
    def __init__(self):
        super().__init__()
        self.metrics=[]
        if self.compact:return
        self.basis()
        self.startwork=self.top
        self.groups.clear();self.cursor=0
        self.group("calibrate")
    def basis(self):
        self.probes={}
        for b in sorted({1,2,4,8}|set(b for a,b in P)):
            h=16 if b&1 else 16|(16*(b&-b))
            assert m.hit(h,1) and m.hit(h,b)
            self.probes[b]=(self.const(b),[self.const(b^h),self.const(1^h)] if b!=1 else [])
    def capture(self,actor,J,dest,mode='live',n=2):
        assert n==2
        start=self.mark()
        if self.compact:
            cache=self.masks.copy()
            self.basis()
        terms=self.prepare(actor,J);prepared=len(self.cmd)
        s=self.add();fields={1<<i:self.add() for i in range(6)}
        for k in range(63,0,-1):
            i=k^(k>>1)
            slot=8+i
            idx=53-i if mode=='wrong' and i in (26,27) else i
            w=self.mark();g=self.pulse(terms,idx)
            rec=self.add(slot) if mode=='shadow' else slot
            pre=len(self.cmd)
            self.op(s,rec)
            self.op(rec,0 if mode=='bypass' else g,1)
            self.trace.append((len(self.cmd),i,slot,rec))
            self.op(s,rec)
            self.op(fields[k&-k],s)
            if self.compact:
                assert mode!='shadow'
                self.clear(w,pre)
        scan=len(self.cmd)
        def split(a):
            if a in fields:return fields[a]
            x=next((v for v in fields if a^v in fields and not(v&(a^v))),a&-a)
            fields[a]=self.add(split(x),split(a^x))
            return fields[a]
        def read(slot,b):
            t,path=self.probes[b]
            z=self.turn(t,slot);self.op(z,slot)
            for g in path:self.op(z,g,1)
            return z
        groups=[split(a) for a,b in P]
        gs=len(self.cmd)
        y=[read(s,b) for b in [1,2,4,8]]
        u=[read(t,b) for t,(a,b) in zip(groups,P)]
        end=len(self.cmd)
        for j,t in enumerate(y): self.op(dest+j,t)
        for j,f in enumerate(decode):
            for k,t in enumerate(u):
                if f>>k&1:self.op(dest+4+j,t)
        writes=len(self.cmd)
        self.clear(start,end)
        if self.compact:self.masks=cache
        self.metrics.append([start[0],prepared,scan,gs,end,writes,len(self.cmd)])

class Small(Grouped):compact=True

def execute(p,key):
    sites,a,j,mode,stop,k,reply,nxt,sec=n.fixture(key)
    src=n.Source(p,*n.init(sites,a,j,key=='Wide'))
    X=list(src.boot);Z=list(X);C,U,V,D,H=[g[1] for g in p.groups]
    first=m.bits(n.count_code(k,a),10);second=m.bits(n.count_code(sec,a),10)
    sig=first+[k,reply,nxt]+second
    taps={};cuts={};hits=[];changes=0;tops=0
    step={w:(j,i,s,r) for j,(w,i,s,r) in enumerate(p.trace)}
    def ready(l):
        return list(enumerate(src.boot[1:74],1))+list(enumerate(sig[:l]+[0]*(23-l),74))+[(i,0) for i in range(p.startwork,p.high)]
    cuts={U:ready(10),V:ready(13),D:ready(23),H:list(enumerate(src.boot))}
    for t,(v,r,b) in enumerate(p.cmd,1):
        g=X[r];old=X[v];X[v]^=g if not b or m.hit(g,old) else 0
        changes+=X[v]!=old
        if b and 9<=v<=71 and X[v]!=old:hits.append([t,v-8,g,old,X[v]])
        if t in step:
            h,i,s,w=step[t];assert v==w and old==sites[i-1]
            new=old^(a if (k if h<63 else sec)==i else 0)
            taps[t]=[(s,old if s!=w else new),(w,new)]
        for l,val in taps.get(t,[])+cuts.get(t,[]):assert X[l]==val,(key,t,l,X[l],val)
    assert Z==X
    assert len(hits)==4*(bool(k and mode!='shadow')+bool(sec)),(key,hits)
    return src,cuts,taps,dict(key=key,response=[k,reply,nxt,sec],real=hits,changes=changes)

def main():
    report={}
    for cls in [m.Circuit,Grouped,Small]:
        c=cls().build()
        summary=c.ledger();summary.pop('trace');summary.pop('writes')
        if cls!=m.Circuit:
            print('per first window, intervals grouped as (turns,adds)')
            summary['sections']=[[sum(b for u,v,b in c.cmd[x:y]),sum(not b for u,v,b in c.cmd[x:y])] for x,y in zip(c.metrics[0],c.metrics[0][1:])]
        print(cls.__name__,summary,flush=True)
        rows=[]
        if cls==Grouped:
            Path('program.bin').write_bytes(m.tape(c.cmd))
        for key in n.CASES:
            if key=='Shadow' and cls==Small:continue
            _,_,_,mode,stop,*_=n.fixture(key)
            z=cls().build(mode,stop)
            src,cuts,taps,row=execute(z,key)
            if (cls==Grouped and key in ['Twin0','Twin1','Bypass','Wrong','Shadow','Singular']) or (cls==m.Circuit and key=='Twin1') or (cls==Small and key=='Twin0'):
                raw,q=src.render(cuts,taps)
                row.update(native=n.digest(raw),reversed=n.run(os.environ['B'],raw,q),audit=sum(map(len,q.values())))
                print(cls.__name__,key,row['response'],row['native'],flush=True)
                if cls==Grouped and key=='Twin1':Path('Group.obl').write_bytes(raw)
            rows.append(row)
        c2=cls()
        c2.capture(m.A,m.H,m.R)
        summary['capturePeak']=c2.high
        report[cls.__name__]=dict(summary=summary,trials=rows)
    Path('lower.json').write_text(json.dumps(report,indent=1)+'\n')
if __name__=='__main__':main()
