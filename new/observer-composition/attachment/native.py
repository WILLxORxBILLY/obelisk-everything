"""Emit and re-read the actual turn/other circuits. Only audit taps use comparison."""
from machine import *
import tempfile,subprocess,os,hashlib
def vec(a):return '['+','.join(map(str,a))+']'
def bankline(g):return vec(vec(v)for v in mat(g))
def digest(s):return hashlib.sha256(s.encode()).hexdigest()
def record(path,s):
    dest=Path(path)
    if '--record' in sys.argv:dest.parent.mkdir(exist_ok=True,parents=True);dest.write_text(s)
    assert dest.read_text()==s

class Native(Engine):
    def __init__(self,b):
        self.raw=['model Flow {',' port '+vec('p'+str(i)for i in range(8)),' compare = '+bankline(b),'}']
        self.orig=tuple('p'+str(i)for i in range(8));self.v=dict(zip(self.orig,b))
        self.b=b;self.ops=[];self.stage='data';self.audit=[];self.sectors=defaultdict(Counter)
    def note(self,stage):self.stage=stage
    def emit(self,op,a,b,ans):
        self.sectors[self.stage][op]+=1
        if op=='compare':
            arg='['+a+'],['+b+']'
        else:arg=a+','+b
        s='v'+str(len(self.ops))
        self.raw.append(s+' = '+op+'('+arg+')')
        self.ops.append((a,b,s,self.stage));self.v[s]=ans
        return s
    def add(self,a,b):return self.emit('other',a,b,self.v[a]^self.v[b])
    def turn(self,a,b):
        if self.stage=='plant' and a==b:return b
        return self.emit('turn',a,b,T(self.v[a],self.v[b]))
    def readout(self,values,expected):
        self.note('audit')
        for a,v in zip(values,expected,strict=True):
            assert self.v[a]==v
            for y,x in zip(self.orig,self.b):
                self.audit.append(self.emit('compare',a,y,B(x,v)))
    def price(self,outputs):
        data=[v for v in self.ops if v[3]!='audit']
        last={s:i for i,row in enumerate(data)for s in row[:2]}
        last.update({o:len(data)for o in outputs})
        live=set(self.orig);peak=8
        for i,(a,b,s,k)in enumerate(data):
            peak=max(peak,len(live)+1)
            assert a in live and b in live
            live.add(s)
            for v in (a,b,s):
                if last.get(v,i)==i:live.discard(v)
        return dict(operations=self.sectors,peak=peak,dataValues=len(data),gradeAlphabet=len({self.v[s]for a,b,s,k in data}|set(self.b)))
    def execute(self,tags,outputs):
        cost=self.price(outputs)
        self.raw.append('read one = [1]')
        # One force judgment per 8 probes encoded by a mismatch detector. An audit instrument only.
        def bit(a,b,choice='other'):
            x=int(a)if a in '01'else self.v[a];y=int(b)if b in '01'else self.v[b]
            return self.emit(choice,a,b,x^y if choice=='other'else x&y)
        groups=[self.audit[j:j+8]for j in range(0,len(self.audit),8)]
        for i,group in enumerate(groups):
            good='1'
            for k in group:
                good=bit(good,k if self.v[k] else bit('1',k),'change')
            self.raw.append('read ok'+str(i)+' = ['+good+']')
        for i in range(len(groups)):self.raw.append('prove force(one,1,ok'+str(i)+',1)')
        code='\n'.join(self.raw)+'\n'
        if tags:record('controls/'+tags+'.obl',code)
        with tempfile.TemporaryDirectory()as td:
            path=Path(td)/'test.obl'
            # Two adversarial changes on longer circuits, every group on short ones.
            negatives=sorted(set([0,len(groups)-1])) if len(self.ops)>5000 else range(len(groups))
            for ix in [-1,*negatives]:
                text=code
                if ix>=0:
                    s='force(one,1,ok'+str(ix)+',1)'
                    text=text.replace('prove '+s,'refute '+s)
                path.write_text(text)
                p=subprocess.run([os.environ['B'],'run',str(path)],capture_output=True)
                assert p.returncode==(0 if ix<0 else 2),(tags,p.returncode,p.stderr[:300],p.stdout[:300])
                data=json.loads(p.stdout)['payload']
                assert data['input']['source_sha256']==digest(text)
                result=data['result']
                assert result['space']==dict(ports=8,rank=8,generated_profiles=256)
                assert len(result['judgments'])==len(groups)
                assert [j['index']for j in result['judgments']if not j['satisfied']]==([]if ix<0 else[ix])
                for x,y,s,stage in self.ops:
                    v=result['values'][s]
                    assert (v if type(v)==int else v['answers'])==(self.v[s] if stage=='audit' else [B(self.v[s],z)for z in self.b]),(s,v)
        return cost|dict(source=digest(code),bytes=len(code),verdicts=len(groups),negative=len(negatives))

def run_all():
    results={}
    for n,b in BANKS.items():
        for tag,route,expected in [('Fresh',[(2,3)],True),('Alternate',[(0,7)],n=='U'),('Skip',[],False),
                                  ('FourYes',[(2,0),(3,0),(2,3),(3,0)],True),
                                  ('FourNo',[(2,0),(0,3),(2,0),(0,3)],True)]:
            v=Native(b);s=v.orig;v.note('plant')
            for i,j in route:s=s[:j]+(v.turn(s[i],s[j]),)+s[j+1:]
            v.note('extract')
            q=tuple(s[(3*k+1)%8]for k in range(8))
            a,r,y,restored=v.recover(q)
            i,j=(0,7)if tag=='Alternate'else(2,3)
            z=(b[i],b[i]^b[j],b[j]) if expected else (0,0,0)
            values=(a,r,y,*restored)
            v.readout(values,z+tuple(b[(3*k+1)%8]for k in range(8)))
            results[n+tag]=v.execute(n+tag,values)
        for tag,cmd,ghost in [('Run',gold,False),('Drop',gold[:24]+((0,0),)+gold[25:],False),
                             ('Drift',tuple(tuple(r)for r in json.load(open('evidence/paths.json'))[n]['short']['counter']),False),
                             ('Idle',((0,0),)*64,False),('Split',((0,0),)*64,True)]:
            v=Native(b)
            s,a,t=v.simulate(v.orig,cmd,ghost)
            intended=b
            for i,j in cmd:intended=step(intended,i,j)
            positive=tag in ('Run','Split')
            v.readout((*s,a,*t),(*intended,b[2]if positive else 0,*(run(b,'Y')if positive else intended)))
            results[n+tag]=v.execute(n+tag,(a,*t))
            print(n+tag,'release',v.v[a],'peak',results[n+tag]['peak'],'sha',results[n+tag]['source'],flush=True)
    print(len(results),'programs,',sum(x['negative'] for x in results.values()),'individual reversals tested, all values independently checked.')
    save('evidence/native.json',results)
if __name__=='__main__':run_all()
