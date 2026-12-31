"""Actual native turn words. No scalar, audit truth or row identity is a program input."""
from pathlib import Path
from itertools import product
from functools import lru_cache
from collections import Counter
import json,sys,subprocess,os,tempfile,hashlib,lzma
W=Path(__file__).resolve().parents[2]/'witness'
sys.path[:0]=[str(W/'charge'),str(W/'peer')]
from lift import actor,quadratic,polar,step,inspect,rank,probes,mul
import pair as bp
from machine import Circuit,tape
from native import csv

# Two fixtures with identical initial margins, ticks 2..4, and tick-one taps 1 and 2.
DELTA=[0,1,-1,-2,2,0,-1,0,3,2,-4,1,0,-5,4,-1,-2,3,3,-3,0]
A=[max(-x,0) for x in DELTA]
A[0]=5
B=[x+y for x,y in zip(A,DELTA)]
D=bp.table({(3,4):1,(4,5):1,(5,5):22})
F=bp.table({(3,5):1,(4,4):1,(5,5):22})
AX=[1<<i for i in range(8)]+probes[:10]+probes[18:]
assert len(AX)==22 and rank(AX)==22
E=1
LEFT,RIGHT=23,44
SITE,MIRROR=65,84
SOURCES=103

def atom(i,v):
    l,h=v%8,v//8
    return actor(i,(2*l+(1^((l&h).bit_count()%2)))+16*(1+2*h))

def cal(v): # express an arbitrary mask in the installed axes by rank decomposition
    a=v;bits=0
    for i,(u,m) in reversed(sorted(basis.items())):
        if a>>i&1:a^=u;bits^=m
    assert a==0
    return [j+1 for j in range(22) if bits>>j&1]
basis={}
for i,x in enumerate(AX):
    r=1<<i
    while x:
        j=x.bit_length()-1
        if j not in basis:basis[j]=(x,r);break
        x^=basis[j][0];r^=basis[j][1]

def raw_oracle(mass):
    # Ordered-pair update in doubled units. No dependence on the compiled tick.
    grid=[[0]*6 for i in range(6)]
    for n,(i,j) in zip(mass,bp.CELLS):grid[i][j]+=n;grid[j][i]+=n
    rows=[];frames=[]
    for t in range(1,5):
        g=[[0]*6 for _ in range(6)]
        for i,j in product(range(6),repeat=2):
            for x,y in [(i+1,j),(i-1,j),(i,j+1),(i,j-1)]:
                if min(x,y)<0 or max(x,y)>=6:x,y=i,j
                g[x][y]+=grid[i][j]
        grid=g
        frame=[grid[i][j]//(1+(i==j)) for i,j in bp.CELLS]
        assert sum(frame)==sum(mass)*4**t
        frames.append(frame)
        for u,k in bp.SCHEDULE:
            if u==t:rows.append(sum(grid[i][j] for i,j in product(range(k),repeat=2))//2)
    return frames,rows

def counts():
    p=raw_oracle(A)[1];q=raw_oracle(B)[1]
    assert q==[p[0]+1]+p[1:]
    assert sum(A)==sum(B)==24 and min(A+B)>=0
    for k in (0,1):
        assert all(sum(d for d,c in zip(DELTA,bp.CELLS) if c[k]==a)==0 for a in range(6))
    assert bp.expected_prefix(B,A)==[1,0,-2,0,-1,0,4,1,0,-3]
    cols=[raw_oracle(bp.table({c:1}))[1] for c in bp.CELLS]
    sizes=[]
    for j,row in enumerate(zip(*cols)):
        s={0}
        for _ in range(24):s={x+y for x in s for y in set(row)}
        cap=1 if j==0 else 2
        assert len(s)>64**(cap-1) and max(s)<64**cap
        sizes.append([len(s),max(s),cap])
    assert [len({a for a in range(256) if quadratic(a)==1 and polar(a,p)}) for p in range(256)]==[0]+[56 if quadratic(x) else 64 for x in range(1,256)]
    for i in range(1,64):
        cells=[step(atom(i,z),1) for z in range(64)]
        assert len(set(cells))==64
        for z,c in enumerate(cells):
            assert quadratic(c)==0 and quadratic(atom(i,z))==1
            assert (inspect(c)&1023)==16*mul(i,1+2*(z//8))+1+2*(z//8)
            assert ((c>>1)&7)+8*((inspect(c)>>1)&7)==z
    return dict(A=A,B=B,U=p,V=q,sizes=sizes)

class Word(bp.Walk):
    def __init__(self,mode):
        Circuit.__init__(self,SOURCES)
        self.states=[];self.events=[];self.markers={}
        self.mode=mode
        self.custom={u:i+1 for i,u in enumerate(AX)}
        self.custom.update(self.masks)
        self.banks={}
        for i in (26,27,28):
            masks=[]
            for d in range(6):
                k=1+d%3+(4 if d>=3 else 0)
                u=actor(i,1<<k)
                b=16^(1<<(k^4))
                assert polar(b,u)==polar(b,E)==1 and quadratic(E^b)==quadratic(u^b)==1
                masks.append([self.install(E^b),self.install(u^b)])
            self.banks[i]=self.install(actor(i,17)),masks
        for d in range(SITE,SOURCES):self.op(d,1)
        self.group('install')
    def install(self,u):
        if u not in self.custom:self.custom[u]=self.add(*cal(u))
        return self.custom[u]
    def unpack(self,start):
        parts=[]
        for raw in range(start,start+21):
            parts.append(self.top)
            for j in range(5):
                x=self.add()
                m=self.mark();s=self.probe(raw,j);e=len(self.cmd)
                self.op(x,s);self.clear(m,e)
        return parts
    def write(self,i,bits):
        m=self.mark()
        first,masks=self.banks[i]
        a=self.add(first)
        for u,mask in zip(bits,masks):
            x=self.add(u)
            for p in mask:self.op(x,p,1)
            self.op(a,x)
        for x,y in zip(bits[:3],bits[3:]):self.cc(a,x,y)
        slot=len(self.events)
        target=(MIRROR if self.mode=='shadow' or (slot==0 and self.mode=='forged') else SITE)+slot
        n=len(self.cmd)
        if self.mode=='forged' and slot==0:self.op(target,a,0)
        elif self.mode=='skipped' and slot==0:self.op(target,0,1)
        else:self.op(target,a,1)
        self.events.append((n+1,slot,target,a))
        self.clear(m,n)
    def run(self):
        cur=self.unpack(LEFT)
        clone=self.unpack(RIGHT)
        self.group('load')
        for t in range(1,5):
            w=5+2*t
            cur=self.tick(cur,w)
            self.group('tick'+str(t))
            self.markers[len(self.cmd)]=(cur,w)
            for u,k in bp.SCHEDULE:
                if u!=t:continue
                m=self.mark()
                terms=[bp.rails(x,w) for (_,j),x in zip(bp.CELLS,cur) if j<k]
                if t==k==1:
                    if self.mode=='split':
                        terms=[[0]+bp.rails(clone[0],5),bp.rails(clone[1],5)]
                    if self.mode=='othercut':
                        terms=[bp.rails(x,w) for (_,j),x in zip(bp.CELLS,cur) if j<2]
                if self.mode=='lower' and (t,k)==(3,3):
                    terms=[bp.rails(cur[0],w)]
                r=self.combine(w,[(1,x) for x in terms])
                stop=len(self.cmd)
                for off in ([0] if t==k==1 else [0,6]):self.write(25+k,r[off:off+6])
                self.clear(m,stop)
            self.group('issue'+str(t))
        assert len(self.events)==19
        self.mid=len(self.cmd)
        self.flip(self.cmd[:]);self.group('reverse')
        return self

def compile_run(word,left,right):
    names=['q'+str(i) for i in range(22)]+['m'+str(i) for i in range(42)]
    inputs=AX+left+right
    matrix=[[polar(u,v) for v in inputs] for u in inputs]
    src=['model Splice {',' port '+csv(names),' compare = '+json.dumps(matrix,separators=(',',':')),'}','nilp = other(q0,q0)']
    slots=['nilp']+names+['nilp']*(word.high-65)
    initial=[0]+inputs+[0]*(word.high-65)
    vals=initial[:]
    frames,obs=raw_oracle(left)
    if word.mode=='split':obs[0]=raw_oracle(right)[1][0]
    if word.mode=='othercut':
        assert obs[1]==obs[0]
        obs[0]=obs[1]
    if word.mode=='lower':
        assert obs[7]==3
        obs[7]=obs[5]
    packet=[(26,obs[0])]+[(25+k,(z>>b)&63) for (_,k),z in zip(bp.SCHEDULE[1:],obs[1:]) for b in [0,6]]
    events={p:(s,t,a) for p,s,t,a in word.events}
    taps=[];truth=[];released=[]
    def capture(k):
        taps.append(slots[k]);truth.append(vals[k])
    i=0;changes=0
    while i<len(word.cmd):
        d=word.cmd[i][0];r=slots[d]
        for _ in range(12):
            if i==len(word.cmd):break
            t,s,g=word.cmd[i]
            if t!=d:break
            old=vals[t];assert s!=t
            vals[t]=step(vals[s],old) if g else vals[s]^old
            changes+=old!=vals[t]
            r=('turn' if g else 'other')+'('+slots[s]+','+r+')'
            i+=1
            if i in events or i in word.markers or i==word.mid:break
        slots[d]=f'w{i}';src.append(f'w{i} = '+r)
        if i in word.markers:
            cur,w=word.markers[i]
            assert [sum(v<<j for j,v in enumerate(vals[x:x+w])) for x in cur]==frames[(w-7)//2]
        if i in events:
            s,t,a=events[i]
            addr,value=packet[s]
            assert vals[a]==atom(addr,value)
            assert vals[t]==(1 if s==0 and word.mode=='skipped' else 1^vals[a])
            capture(a);capture(SITE+s);capture(MIRROR+s)
        if i==word.mid:
            for _,s,t,a in word.events:
                capture(t)
                x=vals[t]
                released.append([inspect(x)&1023,x&255])
            for j in range(SITE,SOURCES):capture(j)
    assert vals==initial
    for j in range(len(vals)):capture(j)
    src+=['case values = '+csv(taps),'read blank = '+csv([0]*len(taps))]
    expected={}
    for k in range(22):
        j=k^4 if k<8 else (8+((k+6-8)%12) if k<20 else k^1)
        # Every basis probe is read. The permutation only orders the columns.
        name='b'+str(k)
        src.append('read '+name+' = compare(q'+str(j)+',values)')
        expected[name]=[polar(AX[j],v) for v in truth]
    src.append('prove force(blank,0,other(b0,'+csv(expected['b0'])+'),0)')
    raw=('\n'.join(src)+'\n').encode()
    log=dict(allocated=word.high,gates=i,turns=sum(g for _,_,g in word.cmd),pairs=len(set((t,s) for t,s,g in word.cmd)),changes=changes,
             groups=word.groups,events=word.events,projections=22*len(taps),posted=released,sourceBytes=len(raw),
             sha=hashlib.sha256(raw).hexdigest(),tape=hashlib.sha256(tape(word.cmd)).hexdigest())
    return raw,expected,log

def issue(name,mode,left,right,record):
    word=Word(mode).run()
    body,expect,z=compile_run(word,left,right)
    if name in ('Genuine','Split','Shadow','Forged','WrongCut','Lower'):
        path=Path(name+'.obl.xz')
        if record:path.write_bytes(lzma.compress(body,preset=1))
        assert lzma.decompress(path.read_bytes())==body
    with tempfile.TemporaryDirectory() as td:
        f=Path(td)/'Splice.obl'
        for rev in (False,True):
            data=body.replace(b'prove force',b'refute force') if rev else body
            f.write_bytes(data)
            cmd=subprocess.run([os.environ['B'],'run',str(f)],capture_output=True)
            assert cmd.returncode==int(rev)*2,(cmd.stderr[:2048],cmd.stdout[:512])
            response=json.loads(cmd.stdout)['payload']
            assert hashlib.sha256(data).hexdigest()==response['input']['source_sha256']
            result=response['result']
            assert result['all_satisfied']!=rev
            assert len(result['judgments'])==1
            for field,expected in expect.items():assert result['values'][field]==expected,field
    return name,z

def main():
    import concurrent.futures
    report=counts()
    jobs=[('Genuine','live',B,A),('Alternate','live',A,B),('Split','split',A,B),
          ('Shadow','shadow',B,A),('Forged','forged',B,A),('Skipped','skipped',B,A),
          ('Lower','lower',D,F),('Rival','live',F,D),('Quiet','live',bp.II,bp.I),('WrongCut','othercut',bp.II,bp.I)]
    record='--record' in sys.argv
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        futures=[pool.submit(issue,*row,record) for row in jobs]
        trials={}
        for f in futures:
            name,z=f.result()
            trials[name]=z
            print(name,z['gates'],'instructions',z['posted'][0],'first release, all native probes and reversal passed',flush=True)
    def post(n):return trials[n]['posted']
    assert post('Genuine')==post('Split')==post('Shadow')==post('Forged')
    assert post('Genuine')[0]==[739,55] and post('Alternate')[0]==[739,52]
    assert post('Genuine')[1:]==post('Alternate')[1:]==post('Skipped')[1:]
    assert post('Skipped')[0]==[0,1] and post('Quiet')==post('WrongCut')
    assert post('Lower')==post('Rival') and raw_oracle(D)[1]!=raw_oracle(F)[1]
    report.update(trials=trials)
    serialized=json.dumps(report,indent=1)+'\n'
    if record:Path('results.json').write_text(serialized)
    assert Path('results.json').read_text()==serialized
    print('Sharp capacities, same-margin threshold and ten-window adversarial pairs passed.')
if __name__=='__main__':main()
