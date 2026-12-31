"""Only the static schedule supplies native operands."""
from machine import *
import subprocess as sp,tempfile,sys,lzma,concurrent.futures,os
def csv(xs):return '['+','.join(map(str,xs))+']'
def plus(names):
    if len(names)==1:return names[0]
    k=len(names)//2
    return 'other('+plus(names[:k])+','+plus(names[k:])+')'
def init(sites,actor,j,wide=False):
    ax=[1<<k for k in range(8)]
    ns=['r'+str(i) for i in range(1,64)]
    axes=['b'+str(k) for k in range(8)] if wide else ns[:8]
    vals=ax+sites[8:]+[actor]
    if not wide:assert sites[:8]==ax
    table=[[hit(u,v) for v in vals] for u in vals]
    src=['model Tap {',' port '+csv(axes+ns[8:]+['actor']),' compare = '+json.dumps(table,separators=(',',':')),'}','nilp = other(actor,actor)']
    def load(v):return plus([b if v>>k&1 else 'nilp' for k,b in enumerate(axes)])
    if wide:src += [f'{r} = '+load(v) for r,v in zip(ns[:8],sites[:8])]
    src += [f'axis{k} = other(nilp,{r})' for k,r in enumerate(axes)]
    src+=['address = '+load(j),'wired = other(nilp,nilp)']
    reg=['nilp']+['axis'+str(k) for k in range(8)]+ns+['actor','address']
    return src,reg,[0]+ax+sites+[actor,j]

class Source:
    def __init__(self,plan,src,reg,boot):
        self.src=src;self.reg=reg+['nilp']*(plan.high-len(reg))
        self.boot=boot+[0]*(plan.high-len(boot))
        self.targets=[];self.truth=[];self.plan=plan
    def render(self,cuts,taps,judgments=(0,)):
        z=self.plan
        events=set(cuts)|set(taps)|{n for _,n,_,_ in z.groups}
        i=0
        while i<len(z.cmd):
            dst=z.cmd[i][0];v=self.reg[dst]
            for _ in range(12):
                t,a,kind=z.cmd[i]
                if t!=dst:break
                v=('turn' if kind else 'other')+'('+self.reg[a]+','+v+')'
                i+=1
                if i in events:break
            self.reg[dst]=f'w{i}'
            self.src.append(f'w{i} = '+v)
            for slot,x in taps.get(i,[])+cuts.get(i,[]):
                self.targets.append(self.reg[slot]);self.truth.append(x)
        self.src.append('case observed = '+csv(self.targets))
        q={}
        self.src.append('read blanks = '+csv([0]*len(self.truth)))
        for k in range(8):
            r=f'obs{k}'
            self.src.append(f'read {r} = compare(axis{k^4},observed)')
            q[r]=[x>>k&1 for x in self.truth]
        for k in judgments:
            self.src.append(f'prove force(blanks,0,other(obs{k},'+csv(q[f'obs{k}'])+'),0)')
        return ('\n'.join(self.src)+'\n').encode(),q

def count_code(i,a):return ((mul(i,a>>4)<<4)|(a>>4)) if i else 0
def fixture(key):
    j,a=26,0x53
    sites=bank(int(key!='Twin0'))
    mode={'Bypass':'bypass','Wrong':'wrong','Shadow':'shadow'}.get(key,'live')
    stop=key=='Unissued'
    if key=='Wide':
        sites[:8]=[0x57,0x33,0xab,0x86,0x80,0xf2,3,0x04]
        j=7
    if key=='Silent':j=2
    if key=='Singular':a=0x52
    if key=='Off':j=0
    assert key!='Singular' or not pos(a) and hit(a,sites[j-1])
    t=53-j if mode=='wrong' else j
    def actual(k):return k if k and pos(a) and hit(a,sites[k-1]) else 0
    k=0 if mode=='bypass' else actual(t)
    reply=(sites[k-1]>>1&1) if k else 0
    nxt=k^reply
    sec=0 if stop else actual(nxt)
    return (sites,a,j,mode,stop,k,reply,nxt,sec)
CASES=['Twin0','Twin1','Unissued','Bypass','Wrong','Shadow','Wide','Silent','Singular','Off']
def sample(key):
    sites,a,j,mode,stop,k,reply,nxt,sec=fixture(key)
    p=Circuit().build(mode,stop)
    src=Source(p,*init(sites,a,j,key=='Wide'))
    taps={}
    for n,(step,i,s,r) in enumerate(p.trace):
        effect=k if n<63 else sec
        old=sites[i-1]
        new=old^(a if i==effect else 0)
        taps[step]=[(s,old if s!=r else new),(r,new)]
    C,U,V,D,Z=[g[1] for g in p.groups]
    values=bits(count_code(k,a),10)+[k,reply,nxt]+bits(count_code(sec,a),10)
    def ready(l):
        return (list(enumerate(src.boot[1:74],1))+list(enumerate(values[:l]+[0]*(23-l),74))
                +[(i,0) for i in range(p.startwork,p.high)])
    cuts={U:ready(10),V:ready(13),D:ready(23),Z:list(enumerate(src.boot))}
    return src.render(cuts,taps),p

def run(exe,raw,q):
    rows=raw.splitlines(keepends=True)
    js=[i for i,r in enumerate(rows) if r.startswith((b'prove ',b'refute '))]
    assert js
    if exe=='-':return len(js)
    with tempfile.TemporaryDirectory() as d:
        path=Path(d)/'Program.obl'
        for flip in [-1,*range(len(js))]:
            b=raw
            if flip!=-1:
                j=js[flip]
                b=b''.join(rows[:j]+[(b'refute ' if rows[j].startswith(b'prove ') else b'prove ')+rows[j].split(b' ',1)[1]]+rows[j+1:])
            path.write_bytes(b)
            proc=sp.run([exe,'run',str(path)],capture_output=True)
            assert proc.returncode==(0 if flip==-1 else 2),(proc.returncode,proc.stderr[:400],proc.stdout[:300])
            pl=json.loads(proc.stdout)['payload']
            assert pl['input']['source_sha256']==digest(b)
            data=pl['result']
            assert len(data['judgments'])==len(js)
            assert [r['index'] for r in data['judgments'] if not r['satisfied']]==([] if flip==-1 else [flip])
            assert data['all_satisfied']==(flip==-1)
            for key,expected in q.items():
                v=data['values'][key]
                if v!=expected:raise ValueError(key,len(v),len(expected),[(i,x,y) for i,(x,y) in enumerate(zip(v,expected)) if x!=y][:10])
            del data,pl,proc
    return len(js)

def check(arg):
    key,exe,record=arg
    (raw,q),p=sample(key)
    path=ROOT/'native'/(key+'.obl.xz')
    if record:path.write_bytes(lzma.compress(raw,preset=1))
    assert raw==lzma.decompress(path.read_bytes())
    r=run(exe,raw,q)
    _,a,j,mode,stop,k,reply,nxt,sec=fixture(key)
    body=raw.split(b'wired = other(nilp,nilp)',1)[1].split(b'case observed',1)[0]
    assert body.count(b'turn(')==p.ledger()['turns'] and body.count(b'other(')==p.ledger()['adds']
    return [key,j,a,k,count_code(k,a),reply,nxt,sec,count_code(sec,a),len(raw),sum(map(len,q.values())),r,
            digest(raw),digest(body),digest(json.dumps(q,sort_keys=True).encode()),p.high,len(p.cmd),p.ledger()['turns']]
if __name__=='__main__':
    keys=[n for n in CASES if n in sys.argv] or CASES
    with concurrent.futures.ThreadPoolExecutor(max_workers=int(os.getenv('JOBS','1'))) as pool:
        for row in pool.map(check,[(key,sys.argv[1],'--record' in sys.argv) for key in keys]):
            print(*row,flush=True)

