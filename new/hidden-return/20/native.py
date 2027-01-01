"""Native grade jobs. Signed comparison labels are external challenge columns only."""
from packet import *
from fixed import matrix
import sys,subprocess,hashlib
def vec(x):return '['+','.join(map(str,x))+']'
class Job:
    def __init__(self,n,name,copy=False):
        self.n=n;self.b=B[n];self.name=name;self.h={};self.proofs=[]
        self.ports=['p'+str(i)for i in range(n)]
        self.E=[1<<i for i in range(n)]
        self.axes=[lin(tuple(self.b),1<<i)for i in range(n)] if n==8 else list(D)
        self.out=['model '+name+' {',' port '+vec(self.ports+(['twin']if copy else [])),
                  ' compare = '+json.dumps(table(self.b,self.E+([32]if copy else [])),separators=(',',':')),'}']
    def let(self,s):
        w='v'+str(len(self.out));self.out.append(w+' = '+s);return w
    def val(self,x):
        if not x:return self.plus('p0','p0')
        if x not in self.h:self.h[x]=reduce(self.plus,[p for i,p in zip(self.E,self.ports)if x&i])
        return self.h[x]
    def plus(self,x,y):return self.let(f'other({x},{y})')
    def step(self,x,y):return self.let(f'turn({x},{y})')
    def delta(self,x,y):return self.plus(y,self.step(x,y))
    def path(self,start,letters):
        t=start
        for i in letters:t=self.step(i,t)
        return t
    def init(self,k):
        self.out.append('read live = '+vec([1]*k))
    def read(self,key,ss,expected):
        self.out.append('case '+key+' = '+vec(ss))
        bits=[]
        for j in range(self.n):
            a=key+'b'+str(j);bits.append(a)
            self.out.append(f'read {a} = compare({self.val(self.axes[j])},{key})')
            z=vec([(x>>j)&1 for x in expected])
            self.proofs.append(f'prove force(live,1,other({a},{z}),0)')
        return bits
    def finish(self):
        Path('native',self.name+'.obl').write_text('\n'.join(self.out+self.proofs)+'\n')
def setup(n):
    j=Job(n,'Frozen'+str(n))
    rows=json.load(open('data/fixed.json'))
    changes=[];ds=[];reverse=[];other=[];goals=[]
    for row in rows:
        v=row[str(n)]['parents']
        x,y,z,t=map(j.val,v)
        a=j.plus(x,y);c=j.plus(z,t)
        for p,q in [(x,y),(z,t)]+list(product((x,y),(z,t))):
            changes.append(j.delta(p,q))
        ds.extend([v[0],v[2]]+[v[k//2]*e for k,e in enumerate(matrix(row['mask']))])
        for k in range(6):
            u=j.val(v[k%4]);w=[a,c] if k<3 else [c,a]
            e=j.path(u,w)
            other.append(e)
            ops=[v[0]^v[1],v[2]^v[3]]
            goals.append(travel(n,v[k%4],ops if k<3 else ops[::-1]))
            reverse.append(j.plus(u,j.path(e,w[::-1])))
    j.init(len(ds))
    j.read('hits',changes,ds);j.read('orders',other,goals);j.read('undo',reverse,[0]*len(ds))
    j.finish()
def current(n):
    j=Job(n,'Live'+str(n),True)
    marks=[];goals=[];ret=[];kinds=[];spent=[];names=[]
    # Fixed hidden chart mask 3 for the two extended paths.
    for i,w in enumerate(['','a','t','aa','abab','abababab','abac','caba','abacabac']):
        p=j.val(7);r=p;z=7
        letters=[]
        for k in w:
            x=32 if k=='t' else moves[n][ord(k)-97]
            u='twin' if k=='t' else j.val(x)
            f=j.step(u,r)
            r=f;letters.append(u)
            assert hit(j.b,x,z);z^=x
        marks.append(r);goals.append(z)
        ret.append(j.plus(p,j.path(r,letters[::-1])))
        kinds.append(i);spent.append(len(w));names.append(int('t' in w))
    j.init(len(goals));bits=j.read('liveTarget',marks,goals)
    j.read('returnDiff',ret,[0]*len(goals))
    # These are row names of paired countermodels, never supplied to an actuator.
    for a,v in [('differentPath',[int(i==7)for i in kinds]),('worked',[int(i>0)for i in spent]),('copyLabel',names),('phaseLabel',[0]*7+[1,1])]:
        j.out.append('read '+a+' = '+vec(v))
        j.proofs.append('refute derive('+vec(bits)+','+a+')')
    j.finish()
def packet(n):
    j=Job(n,'Source'+str(n));j.init(512)
    x=[u%(1<<n)for u in X];a,b=moves[n][:2]
    j.out.append('case start = '+vec([j.val(t)for t in x]))
    j.out.append('read opens = compare('+j.plus(j.val(a),j.val(b))+',start)')
    j.out.append('read signbit = compare('+j.val(lin(j.axes,51))+',start)')
    j.out.append('read window = '+vec(range(512)))
    for name,expected in [('opens',[hit(j.b,t,a^b) for t in x]),('signbit',[dot(t,51) for t in x])]:
        j.proofs.append('prove force(live,1,other('+name+','+vec(expected)+'),0)')
    j.proofs+=['refute covers(opens,window)','refute covers(opens,signbit)']
    j.finish()
def held():
    j=Job(8,'Held',True)
    s=j.val(3);x=j.val(7)
    # Keep both versions. Construct 4 from 7+3, 36 from 7+35.
    t=j.step('p5',s);before=j.step('p5',x)
    j.out.append('case versions = '+vec([s,t,x,before]))
    records=[];truth=[];end=[];rev=[]
    for y in [s,t]:
        r=j.plus(x,y);z=j.step('p6',r)
        for i,p in enumerate([s,t]):
            for k,q in enumerate([r,z]):
                v=3^(32*i)
                records.append(j.delta(p,q));truth.append(v if y==s else 0)
                u=j.plus(p,t if i==0 else s);w=j.plus(q,z if k==0 else r)
                order=[u,w]if i==0 else [w,u]
                e=j.path(x,order);end.append(e);rev.append(j.plus(x,j.path(e,order[::-1])))
    j.init(8)
    j.read('actual',records,truth)
    bits=j.read('completed',end,[103]*8)
    j.read('erased',rev,[0]*8)
    j.out.append('read chart = [1,1,1,1,0,0,0,0]')
    j.proofs.append('refute derive('+vec(bits)+',chart)')
    j.finish()
def clock():
    # G,A labels, compared on the same epoch. External challenge is the *predicted* order sign.
    v=Job(8,'Counter')
    seq=['','AG','GA','AAGG','AGAG','GAGA','GGAA','GGGG','AAAA']
    v.init(len(seq))
    o=v.out;o+=['read zero = other(live,live)']
    m=z='zero'
    for k in range(4):
        for c in 'AG':o.append(f'read {c}{k} = '+vec([int(w[k:k+1]==c) for w in seq]))
        o.append(f'read z{k} = other({z},change({m},G{k}))')
        o.append(f'read m{k} = other({m},A{k})')
        z='z'+str(k);m='m'+str(k)
    for k in reversed(range(4)):
        o.append(f'read u{k} = other({m},A{k})')
        o.append(f'read r{k} = other({z},change(u{k},G{k}))')
        m='u'+str(k);z='r'+str(k)
    o+=['read expected = '+vec([sum(w[:j].count('A')for j,c in enumerate(w) if c=='G')%2 for w in seq])]
    v.proofs+=['prove force(live,1,other(z3,expected),0)','refute covers(m3,expected)','prove force(live,1,r0,0)','prove force(live,1,u0,0)']
    v.finish()
def audit(d):
    engine=Path(d,'work/fund/rust/target/debug/obelisk-lang')
    script=Path(d,'trial20.obl')
    def run(s,neg=None):
        script.write_text(s)
        r=subprocess.run([engine,'run',script],capture_output=True)
        assert r.stdout,(r.stderr,script)
        j=json.loads(r.stdout)['payload']['result']
        if neg is None:assert r.returncode==0 and j['all_satisfied'],[i for i,v in enumerate(j['judgments'])if not v['satisfied']]
        else:assert r.returncode!=0 and [i for i,v in enumerate(j['judgments']) if not v['satisfied']]==[neg]
        return j
    log={}
    for f in sorted(Path('source').glob('*.obl'))+sorted(Path('native').glob('*.obl')):
        if f.stem=='Denied':
            r=subprocess.run([engine,'run',f],capture_output=True,text=True)
            assert r.returncode and 'generated profiles are not boundary ports' in r.stderr
            print(f,'port cast refused');continue
        s=f.read_text();u=run(s);lines=s.splitlines();flips=[]
        if f.stem in ('Actual6','Actual8'):
            n=int(f.stem[-1]);V=u['values']
            def decode(typ):
                return [sum(q<<i for i,q in enumerate(row))for row in zip(*(V[typ+'b'+str(i)]for i in range(n)))]
            y=[103,71,7,39]if n==8 else [55,23,7,39]
            assert decode('outputbank')==(y*2 if n==6 else y*3+[16]+y*3+[22])
            assert not any(decode('reversed'))
            if n==8:assert decode('cuts')==[103,39,39]*2
        for i,k in enumerate(j for j,r in enumerate(lines) if r.startswith(('prove ','refute '))):
            a,c=lines[k].split(' ',1);q=lines.copy();q[k]=('refute' if a=='prove' else 'prove')+' '+c
            x=run('\n'.join(q)+'\n',i)
            assert [j['verdict']for j in u['judgments']]==[j['verdict']for j in x['judgments']]
            flips.append([i,k+1,x['judgments'][i]['verdict']])
        assert len(flips)==len(u['judgments'])
        log[str(f)]=dict(sha=hashlib.sha256(s.encode()).hexdigest(),flips=flips,turns=s.count('turn('))
        print(f,len(flips),'judgments and single reversals',s.count('turn('),'turn expressions')
    print(sum(len(x['flips'])for x in log.values()),'single reversals')
    write('native',log)
if __name__=='__main__':
    for n in (6,8):setup(n);current(n);packet(n)
    held();clock()
    audit(sys.argv[1])
