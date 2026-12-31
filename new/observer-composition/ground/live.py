"""Unstaged integer marker and reversible reader. Physical countermodels in REPORT-39."""
import hashlib,json,os,sys,lzma
from pathlib import Path
from functools import lru_cache
from mass import C,E,J,panel,ap,mk,split
sys.path.insert(0,'splice')
from splice import AX,Word,bp,step,atom,polar,csv,tape
from native import run as native
def bitvec(v,w):
    return [(v>>k)&1 for k in range(w)]

class Mark(Word):
    def __init__(self,mode):
        super().__init__('live')
        self.variant=mode
        self.out=list(range(65,103))+[self.add(1),self.add(1)]
        self.flag=self.add()
        self.checkpoints={}
    def lift(self,slot,origin=True):
        seeds=self.unpack(slot)
        regs=[]
        for x,n in zip(seeds,C):
            v=bp.rails(x,5)
            terms=[(1,v),(1,[0,0]+v),(1,[0,0,0]+v)]
            if origin and n: terms.append((1,bitvec(n,4)))
            regs.append(self.combine(9,terms)[0])
        return regs
    def commit(self,bits):
        m=self.mark()
        first,masks=self.banks[26];a=self.add(first)
        for u,mask in zip(bits,masks):
            x=self.add(u)
            for p in mask:self.op(x,p,1)
            self.op(a,x)
        for x,y in zip(bits[:3],bits[3:]):
            if x and y:self.cc(a,x,y)
        j=len(self.events);n=len(self.cmd)
        self.op(self.out[j],a,1)
        self.events.append((n+1,j,self.out[j],a))
        self.clear(m,n)
    def residue(self,bits,r):
        @lru_cache(None)
        def test(i,q):
            if i<0:return int(q==r)
            a=test(i-1,(2*q)%13);b=test(i-1,(2*q+1)%13)
            if a==b:return a
            return self.add(a,self.prod(bits[i],self.add(a,b)))
        return test(len(bits)-1,0)
    def build(self):
        cur=self.lift(23)
        alt=self.lift(44,False)
        self.group('prepare')
        for t in range(1,5):
            w=9+2*t
            cur=self.tick(cur,w)
            self.group('tick'+str(t))
            self.checkpoints[len(self.cmd)]=(t,cur,w)
            for h,k in bp.SCHEDULE:
                if h!=t:continue
                m=self.mark()
                cut=2 if self.variant=='wrong' and k==t==1 else k
                terms=[(1,bp.rails(x,w)) for (_,j),x in zip(E,cur) if j<cut]
                if self.variant=='foreign' and t==k==1:
                    terms=[(1,[0]+bp.rails(alt[0],9)),(1,bp.rails(alt[1],9))]
                y=self.combine(w,terms)
                fixed=[0]*(2*(5-t))+y+[0]*5
                stop=len(self.cmd)
                for off in range(0,24,6):self.commit(fixed[off:off+6])
                self.clear(m,stop)
            self.group('read'+str(t))
        start=self.mark();ok=1
        for j,x in enumerate(ap(panel(C))):
            bits=[]
            for a in self.out[4*j:4*j+4]:
                ok=self.prod(ok,self.probe(a,4))
                bits.extend(self.probe(a,k) for k in [1,2,3,5,6,7])
            for v in bits[19:]:ok=self.prod(ok,self.add(v,1))
            ok=self.prod(ok,self.residue(bits[:19],x%13))
        end=len(self.cmd)
        self.op(self.flag,ok)
        self.clear(start,end)
        self.group('validate')
        self.mid=len(self.cmd)
        self.flip(self.cmd[:]);self.group('return')
        return self

def issue(mode):
    word=Mark(mode).build()
    left,right=split();assert max(left+right)<32
    values=AX+left+right
    names=['p'+str(j) for j in range(64)]
    matrix=[[polar(x,y) for y in values] for x in values]
    raw=['model Mark {',' port '+csv(names),' compare = '+json.dumps(matrix,separators=(',',':')),'}','nilp = other(p0,p0)']
    slots=['nilp']+names+['nilp']*(word.high-65)
    init=[0]+values+[0]*(word.high-65)
    v=init[:]; expected=ap(panel(mk(left)))
    if mode=='foreign':expected[0]=ap(panel([x*13 for x in right]))[0]
    if mode=='wrong':expected[0]=expected[1]
    live={n:(s,d,a) for n,s,d,a in word.events}
    old=mk(left)
    taps=[];answers=[];seen=[];changes=0
    def capture(q):
        taps.append(slots[q]);answers.append(v[q])
    i=0
    while i<len(word.cmd):
        dst=word.cmd[i][0];rhs=slots[dst]
        for _ in range(12):
            if i==len(word.cmd):break
            d,a,g=word.cmd[i]
            if d!=dst:break
            b=v[d];v[d]=step(v[a],b) if g else b^v[a]
            changes+=v[d]!=b
            rhs=('turn' if g else 'other')+'('+slots[a]+','+rhs+')'
            i+=1
            if i==word.mid or i in live or i in word.checkpoints:break
        slots[dst]='w'+str(i);raw.append(slots[dst]+' = '+rhs)
        if i in word.checkpoints:
            t,regs,w=word.checkpoints[i];old=bp.step(old)
            assert [sum(v[p+j]<<j for j in range(w)) for p in regs]==old
        if i in live:
            j,d,a=live[i];val=expected[j//4]>>(6*(j%4))&63
            assert v[a]==atom(26,val) and v[d]==v[a]^1
            seen.append([i,v[d]])
        if i==word.mid:
            assert v[word.flag]==int(mode=='actual')
            capture(word.flag)
            for q in word.out:capture(q)
            assert answers[1:]==[r[1] for r in seen]
    assert v==init and word.cmd[:word.mid]==word.cmd[word.mid:][::-1]
    for q in range(word.high):capture(q)
    checks={}
    raw+=['case show = '+csv(taps),'read zero = '+csv([0]*len(taps))]
    for k in range(22):
        checks['f'+str(k)]=[polar(AX[k],a) for a in answers]
        raw.append(f'read f{k} = compare(p{k},show)')
    raw.append('prove force(zero,0,other(f4,'+csv(checks['f4'])+'),0)')
    body=('\n'.join(raw)+'\n').encode()
    if mode=='actual':Path('Marked.obl.xz').write_bytes(lzma.compress(body,preset=1))
    ledger=dict(n=i,mid=word.mid,width=word.high,changes=changes,ok=answers[0],groups=word.groups,
                events=seen,targets=word.out,status=word.flag,scalars=expected,checks=len(taps)*22,
                turns=sum(g for d,a,g in word.cmd),directions=len({(d,a) for d,a,g in word.cmd}),
                bytes=len(body),source=hashlib.sha256(body).hexdigest(),binary=hashlib.sha256(tape(word.cmd)).hexdigest())
    print(mode,word.high,i,answers[0],expected,flush=True)
    if mode=='actual':
        Path('marked.bin.xz').write_bytes(lzma.compress(tape(word.cmd),preset=1))
    assert native(os.environ['B'],body,checks)==1
    print(mode,'native execution plus reversed control passed.',flush=True)
    return mode,ledger
if __name__=='__main__':
    from concurrent.futures import ThreadPoolExecutor
    with ThreadPoolExecutor(max_workers=2) as pool:
        report=dict(pool.map(issue,['actual','wrong','foreign']))
    Path('live.json').write_text(json.dumps(report,indent=1)+'\n')
