"""Compile native direct and unlabelled census receivers, with chronological undo."""
from routing import *
from wire import step8
from pathlib import Path
import tempfile,subprocess,os,hashlib,sys
root=Path('controls')
root.mkdir(exist_ok=True)
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
def vec(x):return '['+','.join(map(str,x))+']'
def keep(path,s):
    if '--record'in sys.argv:path.write_text(s)
    assert s==path.read_text(),path
def recode(v):return (int(v!=0),int(v==-1))
def census(n,w='BABDCD'):
    d,codes,lab=targets();g=banks[n];t={}
    for s,y in zip(codes,lab['Y']):
        u=tuple(j for i in range(len(w)+1)for x in [grade(move(s,w[:i]),g)]for j in [x%2,(x>>1)%2])
        out=recode(y) if y!=None else (0,0)
        assert t.setdefault(u,out)==out
    return t
class Body:
 def __init__(self,n):
    self.n=n;self.b=banks[n];self.s=tuple(self.b);self.ops=[];self.names=['p'+str(i)for i in range(8)]
    self.raw=['model Cut {',' port '+vec(self.names),' compare = '+vec(vec(B(x,y)for x in self.b)for y in self.b),'}']
    self.count=Counter();self.vals={}
 def emit(self,o,arg,ans):
    self.count[o]+=1;k='v'+str(len(self.vals));self.vals[k]=ans
    self.raw.append(k+' = '+o+'('+','.join(arg)+')')
    return k
 def apply(self,w):
    for a in w:
        i,j=ops[a]
        self.s=step8(self.s,(i,j));u=self.s[j]
        self.names[j]=self.emit('turn',[self.names[i],self.names[j]],[B(u,x)for x in self.b])
        self.ops.append(a)
 def tap(self,i,j):
    return self.emit('compare',['['+self.names[i]+']','['+self.names[j]+']'],B(self.s[i],self.s[j]))
 def op(self,a,b,op='other'):
    def val(k):return int(k) if k in ('0','1') else self.vals[k]
    return self.emit(op,[a,b],val(a)^val(b) if op=='other' else val(a)&val(b))
 def typed(self):
    if self.n=='E':
        h=self.tap(3,6);s=self.op(self.tap(2,5),self.tap(3,5))
    else:
        h=self.op(self.tap(1,3),self.tap(3,5))
        s=self.op('1',self.op(self.op(self.tap(0,3),self.tap(1,2)),self.tap(2,6)))
    return h,self.op(h,s,'change')
 def count2(self):
    lo=hi=None
    for i,j in comb(range(8),2):
        v=self.tap(i,j)
        if lo is None:lo=v;continue
        a=self.op(lo,v,'change')
        hi=a if hi is None else self.op(hi,a)
        lo=self.op(lo,v)
    return lo,hi
 def anon(self,t,w='BABDCD'):
    pre=self.s
    cols=list(self.count2())
    for a in w:self.apply(a);cols.extend(self.count2())
    self.apply(w[::-1]);assert self.s==pre
    def select(keys,i):
        vs=set(t[k][i]for k in keys)
        if len(vs)==1:return str(vs.pop())
        j=max(range(14),key=lambda j:-abs(sum(2*k[j]-1 for k in keys)))
        r,s=[select([k for k in keys if k[j]==b],i)for b in (0,1)]
        return self.op(r,self.op(cols[j],self.op(r,s),'change'))
    return tuple(select(list(t),i)for i in (0,1))
 def finish(self,expected,taps):
    self.raw.append('read present = [1]')
    for i,t in enumerate(taps):
        assert self.vals[t]==expected[i],(self.vals[t],expected[i])
        self.raw.append('read answer'+str(i)+' = ['+t+']')
    for i,x in enumerate(expected):self.raw.append(f'prove force(present,1,answer{i},{x})')
    return '\n'.join(self.raw)+'\n'
 def run(self,path,code):
    for swap in (-1,0,1):
        rows=code.splitlines(True)
        if swap>=0:rows[swap-2]=rows[swap-2].replace('prove ','refute ')
        z=''.join(rows);path.write_text(z)
        call=subprocess.run([os.environ['B'],'run',str(path)],capture_output=True)
        assert call.returncode==(0 if swap<0 else 2),(call.stderr[:300],call.stdout[:300])
        d=json.loads(call.stdout)['payload'];assert d['input']['source_sha256']==sha(z)
        r=d['result'];assert r['space']==dict(ports=8,rank=8,generated_profiles=256)
        assert len(r['judgments'])==2 and [a['index']for a in r['judgments']if not a['satisfied']]==([] if swap<0 else [swap])
        for k,v in self.vals.items():
            a=r['values'][k]
            assert (a if type(v)==int else a['answers'])==v,(k,v,a)
def run():
 d,codes,ans=targets();data={}
 st=codes[0];alt=['YBYBAYXDAXABXAYAY','XBYBYDYXCYBXCXBYX','BYAYDYCYABXAXYXAY']
 with tempfile.TemporaryDirectory() as t:
    for n,b in banks.items():
        a=census(n)
        tests=[('direct'+str(i),''.join(program[c]for c in w),False)for i,(w,M)in enumerate(d.values())]
        tests += [('blind'+str(i),w,True) for i,w in enumerate(alt+['Y','YBYBAYXDAXABXAYAD'])]
        for label,w,anon in tests:
            body=Body(n);body.apply(w);s=move(st,w);assert tuple(decode(s,b))==body.s
            val=ans['Y'][codes.index(s)]
            taps=body.anon(a) if anon else body.typed()
            body.apply(w[::-1]);assert body.s==tuple(b)
            raw=body.finish(recode(val),taps)
            if anon or label in ('direct3','direct0'):keep(root/(n+label+'.obl'),raw)
            body.run(Path(t)/'body.obl',raw)
            data[n+label]=dict(count=body.count,source=sha(raw),test=val,word=w)
        print(n,'native direct 48, anonymous 5, reversals 106. Example prices',data[n+'blind0']['count'],flush=True)
 keep(Path('runs.json'),json.dumps(data,sort_keys=True,indent=1)+'\n')
if __name__=='__main__':run()
